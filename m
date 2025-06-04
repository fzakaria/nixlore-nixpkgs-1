From: "alper-han" <89567766+alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] video-subtitle-extractor: init at 2.2.0
Date: Wed, 04 Jun 2025 09:38:42 +0000
Message-ID: <413855.patch.b217ea14fe5e@nixpkgs.nixlore.dev>
In-Reply-To: <413855@nixpkgs.nixlore.dev>
References: <413855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413855/commits/b217ea14fe5e86e847ef23440efd40c51267abf9
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-fix-paths-in-config.patch            |  40 +++
 .../0002-fix-main-logic.patch                 |  49 ++++
 .../0003-remove-unused-dependency.patch       |  26 ++
 .../0004-fix-typomap-logic.patch              |  53 ++++
 .../0005-fix-videosubfinder-runner.patch      |   9 +
 ...006-fix-process-termination-on-nixos.patch |  28 ++
 .../0007-fix-gui-icon-paths.patch             |  26 ++
 .../0008-remove-gui-opacity-animation.patch   |  18 ++
 .../vi/video-subtitle-extractor/package.nix   | 257 ++++++++++++++++++
 9 files changed, 506 insertions(+)
 create mode 100644 pkgs/by-name/vi/video-subtitle-extractor/0001-fix-paths-in-config.patch
 create mode 100644 pkgs/by-name/vi/video-subtitle-extractor/0002-fix-main-logic.patch
 create mode 100644 pkgs/by-name/vi/video-subtitle-extractor/0003-remove-unused-dependency.patch
 create mode 100644 pkgs/by-name/vi/video-subtitle-extractor/0004-fix-typomap-logic.patch
 create mode 100644 pkgs/by-name/vi/video-subtitle-extractor/0005-fix-videosubfinder-runner.patch
 create mode 100644 pkgs/by-name/vi/video-subtitle-extractor/0006-fix-process-termination-on-nixos.patch
 create mode 100644 pkgs/by-name/vi/video-subtitle-extractor/0007-fix-gui-icon-paths.patch
 create mode 100644 pkgs/by-name/vi/video-subtitle-extractor/0008-remove-gui-opacity-animation.patch
 create mode 100644 pkgs/by-name/vi/video-subtitle-extractor/package.nix

diff --git a/pkgs/by-name/vi/video-subtitle-extractor/0001-fix-paths-in-config.patch b/pkgs/by-name/vi/video-subtitle-extractor/0001-fix-paths-in-config.patch
new file mode 100644
index 000000000000..b133b2434fb9
--- /dev/null
+++ b/pkgs/by-name/vi/video-subtitle-extractor/0001-fix-paths-in-config.patch
@@ -0,0 +1,40 @@
+--- a/backend/config.py
++++ b/backend/config.py
+@@ -36,7 +36,7 @@
+         'Español': 'es',
+         'Turkish': 'tr'
+     }
+-    interface = OptionsConfigItem("Window", "Interface", "ChineseSimplified", OptionsValidator(intefaceTexts.values()), restart = True)
++    interface = OptionsConfigItem("Window", "Interface", "en", OptionsValidator(intefaceTexts.values()), restart = True)
+     
+     # 窗口位置和大小
+     windowX = ConfigItem("Window", "X", None)
+@@ -49,7 +49,7 @@
+     subtitleSelectionAreas = ConfigItem("Main", "SubtitleSelectionAreas", "0.78,0.99,0.05,0.95")
+ 
+     # 字幕语言设置
+-    language = OptionsConfigItem("Main", "Language", "ch", OptionsValidator([name for name in tr["Language"]]))
++    language = OptionsConfigItem("Main", "Language", "en", OptionsValidator([name for name in tr["Language"]]))
+     # 识别模式设置
+     mode = OptionsConfigItem("Main", "Mode", "fast",  OptionsValidator(["auto", "fast", "accurate"]))
+     # 是否生成TXT文本字幕
+@@ -89,7 +89,7 @@
+     # 是否使用硬件加速
+     hardwareAcceleration = ConfigItem("Main", "HardwareAcceleration", HARDWARD_ACCELERATION_OPTION, BoolValidator())
+     # 启动时检查应用更新
+-    checkUpdateOnStartup = ConfigItem("Main", "CheckUpdateOnStartup", True, BoolValidator())
++    checkUpdateOnStartup = ConfigItem("Main", "CheckUpdateOnStartup", False, BoolValidator())
+     # 视频保存目录
+     saveDirectory = ConfigItem("Main", "SaveDirectory", "", ConfigValidator())
+     # VideoSubFinder CPU核心数
+@@ -97,7 +97,9 @@
+     # VideoSubFinder 视频解码组件
+     videoSubFinderDecoder = OptionsConfigItem("Main", "VideoSubFinderDecoder", VideoSubFinderDecoder.OPENCV, OptionsValidator(VideoSubFinderDecoder), EnumSerializer(VideoSubFinderDecoder))
+ 
+-CONFIG_FILE = 'config/config.json'
++CONFIG_DIR = os.path.join(os.path.expanduser('~'), '.config', 'video-subtitle-extractor')
++CONFIG_FILE = os.path.join(CONFIG_DIR, 'config.json')
++os.makedirs(CONFIG_DIR, exist_ok=True)
+ config = Config()
+ qconfig.load(CONFIG_FILE, config)
+ 
diff --git a/pkgs/by-name/vi/video-subtitle-extractor/0002-fix-main-logic.patch b/pkgs/by-name/vi/video-subtitle-extractor/0002-fix-main-logic.patch
new file mode 100644
index 000000000000..cc0349f1734e
--- /dev/null
+++ b/pkgs/by-name/vi/video-subtitle-extractor/0002-fix-main-logic.patch
@@ -0,0 +1,49 @@
+--- a/backend/main.py
++++ b/backend/main.py
+@@ -61,7 +61,7 @@
+         # 通过视频路径获取视频名称
+         self.vd_name = Path(self.video_path).stem
+         # 临时存储文件夹
+-        self.temp_output_dir = os.path.join(os.path.dirname(BASE_DIR), 'output', str(self.vd_name))
++        self.temp_output_dir = os.path.join(os.path.expanduser('~'), '.cache', 'video-subtitle-extractor', str(self.vd_name))
+         # 视频帧总数
+         self.frame_count = self.video_cap.get(cv2.CAP_PROP_FRAME_COUNT)
+         # 视频帧率
+@@ -452,8 +452,26 @@
+         if platform.system() == 'Windows':
+             path_vsf = os.path.join(BASE_DIR, 'subfinder', 'windows', 'VideoSubFinderWXW.exe')
+         else:
+-            path_vsf = os.path.join(BASE_DIR, 'subfinder', 'linux', 'VideoSubFinderCli.run')
+-            os.chmod(path_vsf, 0o775)
++            # Create a writable copy of subfinder in cache directory
++            import shutil
++            cache_subfinder_dir = os.path.join(os.path.expanduser('~'), '.cache', 'video-subtitle-extractor', 'subfinder', 'linux')
++            original_subfinder_dir = os.path.join(BASE_DIR, 'subfinder', 'linux')
++
++            # To ensure it's a clean copy with correct permissions, remove old one.
++            if os.path.exists(cache_subfinder_dir):
++                shutil.rmtree(cache_subfinder_dir)
++
++            shutil.copytree(original_subfinder_dir, cache_subfinder_dir)
++
++            # Make copied directory and all its contents writable by user
++            os.chmod(cache_subfinder_dir, 0o775)
++            for root, dirs, files in os.walk(cache_subfinder_dir):
++                for name in dirs:
++                    os.chmod(os.path.join(root, name), 0o775)
++                for name in files:
++                    os.chmod(os.path.join(root, name), 0o775)
++
++            path_vsf = os.path.join(cache_subfinder_dir, 'VideoSubFinderCli.run')
+         # ：图像上半部分所占百分比，取值【0-1】
+         top_end = 1 - self.sub_area.ymin / self.frame_height
+         # bottom_end：图像下半部分所占百分比，取值【0-1】
+@@ -496,7 +514,7 @@
+             self.vsf_running = True
+             try:
+                 p = subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, bufsize=1,
+-                                    close_fds='posix' in sys.builtin_module_names, shell=True, creationflags=subprocess.CREATE_NEW_PROCESS_GROUP)
++                                    close_fds='posix' in sys.builtin_module_names, shell=True)
+                 Thread(target=vsf_output, daemon=True, args=(p.stderr,)).start()
+                 ProcessManager.instance().add_process(p)
+                 self.manage_process(p.pid)
diff --git a/pkgs/by-name/vi/video-subtitle-extractor/0003-remove-unused-dependency.patch b/pkgs/by-name/vi/video-subtitle-extractor/0003-remove-unused-dependency.patch
new file mode 100644
index 000000000000..5a19f1fa7778
--- /dev/null
+++ b/pkgs/by-name/vi/video-subtitle-extractor/0003-remove-unused-dependency.patch
@@ -0,0 +1,26 @@
+--- a/backend/tools/paddle_model_config.py
++++ b/backend/tools/paddle_model_config.py
+@@ -1,7 +1,6 @@
+ import os
+ import re
+ from pathlib import Path
+-from fsplit.filesplit import Filesplit
+ from backend.config import BASE_DIR, config
+ 
+ class PaddleModelConfig:
+@@ -96,14 +95,7 @@ class PaddleModelConfig:
+             else:
+                 self.REC_IMAGE_SHAPE = '3,48,320'
+ 
+-            # 查看该路径下是否有文本模型识别完整文件，没有的话合并小文件生成完整文件
+-            if 'inference.pdiparams' not in (os.listdir(self.REC_MODEL_PATH)):
+-                fs = Filesplit()
+-                fs.merge(input_dir=self.REC_MODEL_PATH)
+-            # 查看该路径下是否有文本模型识别完整文件，没有的话合并小文件生成完整文件
+-            if 'inference.pdiparams' not in (os.listdir(self.DET_MODEL_PATH)):
+-                fs = Filesplit()
+-                fs.merge(input_dir=self.DET_MODEL_PATH)
++            # File merging is handled externally, skipping filesplit dependency
+    
+     def convertToOnnxModelIfNeeded(self, model_dir, model_filename="inference.pdmodel", params_filename="inference.pdiparams", opset_version=14):
+         """Converts a Paddle model to ONNX if ONNX providers are available and the model does not already exist."""
diff --git a/pkgs/by-name/vi/video-subtitle-extractor/0004-fix-typomap-logic.patch b/pkgs/by-name/vi/video-subtitle-extractor/0004-fix-typomap-logic.patch
new file mode 100644
index 000000000000..1f1b03c1a6b1
--- /dev/null
+++ b/pkgs/by-name/vi/video-subtitle-extractor/0004-fix-typomap-logic.patch
@@ -0,0 +1,53 @@
+--- a/backend/tools/reformat.py
++++ b/backend/tools/reformat.py
+@@ -12,6 +12,7 @@ import traceback
+ import pysrt
+ import wordsegment as ws
+ import re
++import shutil
+ 
+ def execute(path, lang='en'):
+     try:
+@@ -43,14 +44,34 @@ def execute(path, lang='en'):
+                     "needn't", "oughtn't", "shan't", "shouldn't", "usedn't", "won't", "wouldn't", "that's", "what's", "it'll"]
+         verb_form_map = {}
+ 
+-        typo_map_path = os.path.join(os.path.dirname(os.path.dirname(__file__)), 'configs', 'typoMap.json')
+-        try:
+-            with open(typo_map_path, 'r', encoding='utf-8') as load_f:
+-                typo_map = json.load(load_f)
+-        except Exception as e:
+-            print(f"Error: Failed to load typoMap.json: {str(e)}")
+-            print(traceback.format_exc())
+-            typo_map = {}
++        config_dir = os.path.join(os.path.expanduser('~'), '.config', 'video-subtitle-extractor')
++        user_typo_map_path = os.path.join(config_dir, 'typoMap.json')
++        default_typo_map_path = os.path.join(os.path.dirname(os.path.dirname(__file__)), 'configs', 'typoMap.json')
++        
++        if os.path.exists(user_typo_map_path):
++            typo_map_path = user_typo_map_path
++        elif os.path.exists(default_typo_map_path):
++            os.makedirs(config_dir, exist_ok=True)
++            import shutil
++            shutil.copy2(default_typo_map_path, user_typo_map_path)
++            os.chmod(user_typo_map_path, 0o664)  # Make the file writable for the user
++            typo_map_path = user_typo_map_path
++            print(f"Created user typoMap.json at: {user_typo_map_path}")
++        else:
++            typo_map_path = None
++        
++        typo_map = {}
++        if typo_map_path:
++            try:
++                with open(typo_map_path, 'r', encoding='utf-8') as load_f:
++                    typo_map = json.load(load_f)
++                print(f"Loaded typoMap.json from: {typo_map_path}")
++            except Exception as e:
++                print(f"Error: Failed to load typoMap.json: {str(e)}")
++                print(traceback.format_exc())
++                typo_map = {}
++        else:
++            print("No typoMap.json found, using empty typo corrections")
+ 
+         for verb in verb_forms:
+             verb_form_map[verb.replace("'", "").lower()] = verb
diff --git a/pkgs/by-name/vi/video-subtitle-extractor/0005-fix-videosubfinder-runner.patch b/pkgs/by-name/vi/video-subtitle-extractor/0005-fix-videosubfinder-runner.patch
new file mode 100644
index 000000000000..b6edf1f2561b
--- /dev/null
+++ b/pkgs/by-name/vi/video-subtitle-extractor/0005-fix-videosubfinder-runner.patch
@@ -0,0 +1,9 @@
+--- a/backend/subfinder/linux/VideoSubFinderCli.run
++++ b/backend/subfinder/linux/VideoSubFinderCli.run
+@@ -1,5 +1,4 @@
+ #!/bin/sh
+ cd ${0%/*}
+-export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD:/lib64
+-chmod +x ./VideoSubFinderCli
++export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD
+ ./VideoSubFinderCli "$@"
diff --git a/pkgs/by-name/vi/video-subtitle-extractor/0006-fix-process-termination-on-nixos.patch b/pkgs/by-name/vi/video-subtitle-extractor/0006-fix-process-termination-on-nixos.patch
new file mode 100644
index 000000000000..f04c54da4769
--- /dev/null
+++ b/pkgs/by-name/vi/video-subtitle-extractor/0006-fix-process-termination-on-nixos.patch
@@ -0,0 +1,28 @@
+--- a/backend/tools/process_manager.py
++++ b/backend/tools/process_manager.py
+@@ -120,9 +120,20 @@ class ProcessManager:
+                 subprocess.run(['taskkill', '/F', '/T', '/PID', str(pid)], 
+                     stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=3)
+             else:
+-                subprocess.run(['pkill', '-9', '-P', str(pid)], 
+-                            stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=2)
+-                subprocess.run(['kill', '-9', str(pid)], 
+-                    stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=3)
++                # NixOS requires absolute paths for commands in subprocess
++                pkill_path = '/run/current-system/sw/bin/pkill'
++                kill_path = '/run/current-system/sw/bin/kill'
++                if os.path.exists(pkill_path):
++                    subprocess.run([pkill_path, '-9', '-P', str(pid)], 
++                                stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=2)
++                if os.path.exists(kill_path):
++                    subprocess.run([kill_path, '-9', str(pid)], 
++                        stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=3)
++                else:
++                    # Fallback for non-NixOS linux
++                    subprocess.run(['pkill', '-9', '-P', str(pid)],
++                                stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=2)
++                    subprocess.run(['kill', '-9', str(pid)],
++                                    stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=3)
+         except Exception as e:
+             print(f"Error forcibly terminating process with PID {pid}: {str(e)}")
+\ No newline at end of file
diff --git a/pkgs/by-name/vi/video-subtitle-extractor/0007-fix-gui-icon-paths.patch b/pkgs/by-name/vi/video-subtitle-extractor/0007-fix-gui-icon-paths.patch
new file mode 100644
index 000000000000..1fce0b23e8ed
--- /dev/null
+++ b/pkgs/by-name/vi/video-subtitle-extractor/0007-fix-gui-icon-paths.patch
@@ -0,0 +1,26 @@
+--- a/ui/icon/my_fluent_icon.py
++++ b/ui/icon/my_fluent_icon.py
+@@ -1,3 +1,4 @@
++import os
+ from enum import Enum
+ 
+ from qfluentwidgets import getIconColor, Theme, FluentIconBase
+@@ -8,4 +9,4 @@ class MyFluentIcon(FluentIconBase, Enum)
+ 
+     def path(self, theme=Theme.AUTO):
+         # getIconColor() return "white" or "black" according to current theme
+-        return f'./ui/icon/{self.value}_{getIconColor(theme)}.svg'
++        return os.path.abspath(os.path.join(os.path.dirname(__file__), f'{self.value}_{getIconColor(theme)}.svg'))
+--- a/gui.py
++++ b/gui.py
+@@ -43,7 +43,9 @@
+         # self.themeListener.start()
+  
+         # 设置窗口图标
+-        self.setWindowIcon(QtGui.QIcon("design/vse.ico"))
++        script_dir = os.path.dirname(os.path.abspath(__file__))
++        icon_path = os.path.abspath(os.path.join(script_dir, "..", "icons", "hicolor", "128x128", "apps", "video-subtitle-extractor.png"))
++        self.setWindowIcon(QtGui.QIcon(icon_path))
+         self.setWindowTitle(tr['SubtitleExtractorGUI']['Title'] + " v" + VERSION)
+         # 创建界面布局
+         self._create_layout()
diff --git a/pkgs/by-name/vi/video-subtitle-extractor/0008-remove-gui-opacity-animation.patch b/pkgs/by-name/vi/video-subtitle-extractor/0008-remove-gui-opacity-animation.patch
new file mode 100644
index 000000000000..0c717079d574
--- /dev/null
+++ b/pkgs/by-name/vi/video-subtitle-extractor/0008-remove-gui-opacity-animation.patch
@@ -0,0 +1,18 @@
+--- a/gui.py
++++ b/gui.py
+@@ -172,14 +172,6 @@
+     app = QtWidgets.QApplication(sys.argv)
+     app.setAttribute(Qt.AA_DontCreateNativeWidgetSiblings)
+     window = SubtitleExtractorGUI()
+-    # 先设置透明, 再显示, 否则会有闪烁的效果
+-    window.setWindowOpacity(0.0)
+     window.show()
+     window.load_window_position()
+-    # 使用动画效果逐渐显示窗口
+-    animation = QtCore.QPropertyAnimation(window, b"windowOpacity")
+-    animation.setDuration(300)  # 300毫秒的动画
+-    animation.setStartValue(0.0)
+-    animation.setEndValue(1.0)
+-    animation.start()
+     app.exec()
+\ No newline at end of file
diff --git a/pkgs/by-name/vi/video-subtitle-extractor/package.nix b/pkgs/by-name/vi/video-subtitle-extractor/package.nix
new file mode 100644
index 000000000000..9c54c3c9779a
--- /dev/null
+++ b/pkgs/by-name/vi/video-subtitle-extractor/package.nix
@@ -0,0 +1,257 @@
+{
+  lib,
+  python312Packages,
+  fetchFromGitHub,
+  fetchPypi,
+  qt6,
+  ffmpeg,
+  psmisc,
+  util-linux,
+  stdenv,
+  makeDesktopItem,
+  zlib,
+  ccache,
+  copyDesktopItems,
+  addDriverRunpath,
+  cudaPackages_11,
+  config,
+  cudaSupport ? config.cudaSupport,
+  imagemagick,
+}:
+
+let
+  pythonPackages = python312Packages;
+
+  wordsegment = pythonPackages.buildPythonPackage rec {
+    pname = "wordsegment";
+    version = "1.3.1";
+    pyproject = true;
+
+    src = fetchPypi {
+      inherit pname version;
+      hash = "sha256-Pcx80em7o/P/5qDlTZg3e8UC/DTp6djIGZrFY2kk8CM=";
+    };
+
+    build-system = [ pythonPackages.setuptools ];
+
+    doCheck = false;
+
+    meta.license = lib.licenses.asl20;
+  };
+
+  paddleocr = pythonPackages.buildPythonPackage rec {
+    pname = "paddleocr";
+    version = "2.10.0";
+    format = "wheel";
+
+    src = fetchPypi {
+      inherit pname version;
+      format = "wheel";
+      python = "py3";
+      dist = "py3";
+      abi = "none";
+      platform = "any";
+      hash = "sha256-ON+BjYegCvhUy/0U4zYV7cPE+iyutmIUnVHm8uISAT8=";
+    };
+
+    doCheck = false;
+
+    meta.license = lib.licenses.asl20;
+  };
+
+  paddlepaddle-cuda = pythonPackages.paddlepaddle.override { cudaSupport = true; };
+
+in
+pythonPackages.buildPythonApplication rec {
+  pname = "video-subtitle-extractor";
+  version = "2.2.0";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "eritpchy";
+    repo = "video-subtitle-extractor";
+    tag = version;
+    hash = "sha256-ZJ+p4d0UV30zLZ5CgwnWKbPsJrkQgnWFvxzLduAXidU=";
+  };
+
+  # Patches are applied in order to adapt the application for NixOS.
+  patches = [
+    # 0001: Correct paths to use user's config directory instead of relative paths.
+    ./0001-fix-paths-in-config.patch
+
+    # 0002: Fixes relative paths, progress indicator, and Linux process handling.
+    ./0002-fix-main-logic.patch
+
+    # 0003: Removes an unused dependency by adjusting model path logic.
+    ./0003-remove-unused-dependency.patch
+
+    # 0004: Manages the typo correction map, copying it to a writable user directory.
+    ./0004-fix-typomap-logic.patch
+
+    # 0005: Fixes the shell script runner for VideoSubFinder.
+    ./0005-fix-videosubfinder-runner.patch
+
+    # 0006: Uses absolute paths for pkill/kill to ensure proper process termination on NixOS.
+    ./0006-fix-process-termination-on-nixos.patch
+
+    # 0007: Fixes icon paths in the GUI to be absolute, preventing "file not found" errors.
+    ./0007-fix-gui-icon-paths.patch
+
+    # 0008: Removes a window opacity animation that caused warnings on some window managers.
+    ./0008-remove-gui-opacity-animation.patch
+  ];
+
+  prePatch = ''
+    # Normalize line endings before applying patches (convert CRLF to LF)
+    find . -name "*.py" -exec sed -i 's/\r$//' {} \;
+    find . -name "*.run" -exec sed -i 's/\r$//' {} \;
+  '';
+
+  nativeBuildInputs = [
+    pythonPackages.cython
+    copyDesktopItems
+    qt6.wrapQtAppsHook
+    imagemagick
+  ] ++ lib.optionals cudaSupport [ addDriverRunpath ];
+
+  buildInputs =
+    [
+      qt6.qtbase
+      qt6.qtwayland
+      ccache
+      zlib
+      (lib.getLib stdenv.cc.cc)
+      ffmpeg
+      psmisc
+      util-linux
+    ]
+    ++ lib.optionals cudaSupport (
+      with cudaPackages_11;
+      [
+        cudatoolkit.lib
+        cudatoolkit.out
+        cudnn_8_6
+      ]
+    );
+
+  dependencies =
+    with pythonPackages;
+    [
+      scikit-image
+      shapely
+      tqdm
+      requests
+      pysrt
+      levenshtein
+      lmdb
+      pyclipper
+      beautifulsoup4
+      python-docx
+      albumentations
+      wordsegment
+      opencv4
+      pillow
+      paddleocr
+      pyside6
+      pyside6-fluent-widgets
+      show-in-file-manager
+    ]
+    ++ lib.optionals cudaSupport [
+      paddlepaddle-cuda
+    ]
+    ++ lib.optionals (!cudaSupport) [
+      paddlepaddle
+      onnxruntime
+    ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "video-subtitle-extractor";
+      exec = "video-subtitle-extractor";
+      icon = "video-subtitle-extractor";
+      desktopName = "Video Subtitle Extractor";
+      comment = "AI-powered video subtitle extraction tool";
+      categories = [
+        "AudioVideo"
+        "Video"
+      ];
+      terminal = false;
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    # --- Start of model parameters merging ---
+    # These steps merge split model files.
+    if [ -f backend/models/V2/ch_rec/fs_manifest.csv ]; then
+      cd backend/models/V2/ch_rec/ && cat inference_*.pdiparams > inference.pdiparams && cd - > /dev/null
+    fi
+
+    if [ -f backend/models/V4/ch_det/fs_manifest.csv ]; then
+      cd backend/models/V4/ch_det/ && cat inference_*.pdiparams > inference.pdiparams && cd - > /dev/null
+    fi
+
+    # Clean up split model files after merging
+    find backend/models -name "fs_manifest.csv" -delete
+    find backend/models -name "inference_*.pdiparams" -delete
+    # --- End of model parameters merging ---
+
+    # Create necessary directories in the output path
+    mkdir -p $out/bin \
+             $out/share/video-subtitle-extractor \
+             $out/share/icons/hicolor/128x128/apps
+
+    # Copy only the necessary application files to the share directory
+    cp -r backend ui gui.py $out/share/video-subtitle-extractor/
+
+    # Install the icon by converting it to PNG
+    magick design/vse.ico $out/share/icons/hicolor/128x128/apps/video-subtitle-extractor.png
+
+    # Make the main script executable
+    chmod +x $out/share/video-subtitle-extractor/gui.py
+
+    # Create a symbolic link in the bin directory to make the app available in PATH
+    ln -s $out/share/video-subtitle-extractor/gui.py $out/bin/video-subtitle-extractor
+
+    runHook postInstall
+  '';
+
+  dontWrapQtApps = false;
+
+  makeWrapperArgs = [
+    "\${qtWrapperArgs[@]}"
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        ccache
+        psmisc
+        util-linux
+        ffmpeg
+      ]
+    }"
+  ];
+
+  postFixup = ''
+    wrapPythonProgramsIn "$out/share/video-subtitle-extractor" "$out $pythonPath"
+  '';
+
+  doCheck = false; # no test
+
+  meta = {
+    description = "AI-powered video subtitle extraction tool";
+    longDescription = ''
+      Video Subtitle Extractor is an advanced subtitle extraction tool that uses AI-powered OCR
+      to extract subtitles from video files. ${
+        lib.optionalString cudaSupport "This GPU-accelerated version"
+        + lib.optionalString (!cudaSupport) "This CPU-only version"
+      } provides reliable subtitle
+      extraction with PaddlePaddle OCR in multiple languages.
+    '';
+    changelog = "https://github.com/eritpchy/video-subtitle-extractor/releases/tag/${version}";
+    homepage = "https://github.com/eritpchy/video-subtitle-extractor";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ alper-han ];
+    mainProgram = "video-subtitle-extractor";
+  };
+}
