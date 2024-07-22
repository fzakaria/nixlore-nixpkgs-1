From: "StillToad" <StillToad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] manuskript: fix broken Python dependencies, add me as maintainer
Date: Mon, 22 Jul 2024 20:54:21 +0000
Message-ID: <329075.c2243797877@nixpkgs.nixlore.dev>
In-Reply-To: <329075@nixpkgs.nixlore.dev>
References: <329075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329075#issuecomment-2243797877
X-GitHub-Login: StillToad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `manuskript` builds for me locally on current `master` without changes. Please check locally and report back if this isn't the case for you. Also if you would still like to add yourself as maintainer, I'd be happy to merge after you drop the other commits 👍

manuskript builds, but i wasn't able to launch it without pinning to python311Packages:
`📁 nixpkgs 🌿 manuskript-fix 💞
🕒 01:52 PM💖 manuskript -v
Qt: Session management error: None of the authentication protocols specified are supported
INFO> Logging to file: /home/strawbee/.local/share/manuskript/manuskript/logs/2024-07-22_13-52-59_manuskript#520164.log
INFO> Operating System: Linux-6.6.41-x86_64-with-glibc2.39
INFO> Hardware: x86_64 /
INFO> Running from unpackaged source code.
INFO> Manuskript 0.16.1 (Python 3.12.4)
INFO> * PyQt 5.15.9 (compiled against Qt 5.15.14)
INFO>   * Qt 5.15.14 (runtime)
INFO> * lxml.etree 5.2.2.0
INFO>   * libxml   2.12.7 (compiled: 2.12.7)
INFO>   * libxslt  1.1.41 (compiled: 1.1.41)
INFO> * pyEnchant N/A (libenchant: N/A)
INFO> * pySpellChecker N/A
INFO> * Symspellpy N/A
INFO> * Markdown N/A
INFO> Web rendering engine: QTextEdit
INFO> Preferred translation: ['en-US', 'en', 'en-Latn-US'] (based on available ui languages)
INFO> Using the builtin translation. (U.S. English)
Fatal Python error: Segmentation fault

Current thread 0x00007fafff8fb740 (most recent call first):
  File "/nix/store/1k5imkl28cjsr5f6zh6nppxy2s18wxc2-manuskript-0.16.1/bin/../manuskript/models/outlineModel.py", line 8 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 995 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/nix/store/1k5imkl28cjsr5f6zh6nppxy2s18wxc2-manuskript-0.16.1/bin/../manuskript/models/__init__.py", line 5 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 995 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 1310 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/nix/store/1k5imkl28cjsr5f6zh6nppxy2s18wxc2-manuskript-0.16.1/bin/../manuskript/load_save/version_0.py", line 17 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 995 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/nix/store/1k5imkl28cjsr5f6zh6nppxy2s18wxc2-manuskript-0.16.1/bin/../manuskript/loadSave.py", line 9 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 995 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 1415 in _handle_fromlist
  File "/nix/store/1k5imkl28cjsr5f6zh6nppxy2s18wxc2-manuskript-0.16.1/bin/../manuskript/mainWindow.py", line 18 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 995 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/nix/store/1k5imkl28cjsr5f6zh6nppxy2s18wxc2-manuskript-0.16.1/bin/../manuskript/main.py", line 177 in prepare
  File "/nix/store/1k5imkl28cjsr5f6zh6nppxy2s18wxc2-manuskript-0.16.1/bin/../manuskript/main.py", line 308 in run
  File "/nix/store/1k5imkl28cjsr5f6zh6nppxy2s18wxc2-manuskript-0.16.1/bin/.manuskript-wrapped", line 14 in <module>

Extension modules: PyQt5.QtCore, PyQt5.QtGui, PyQt5.QtWidgets, PyQt5.QtXml, PyQt5.QtWebChannel, PyQt5.QtTest, PyQt5.QtSvg, PyQt5.QtSql, PyQt5.QtNetwork, PyQt5.QtQml, PyQt5.QtQuick, PyQt5.QtQuickWidgets, PyQt5.QtPrintSupport, PyQt5.QtOpenGL, PyQt5.QtDBus, lxml._elementpath, lxml.etree (total: 17)
[1]    520164 segmentation fault (core dumped)  manuskript -v
`
