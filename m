From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] cuda-modules: fixed output derivations and new modules
Date: Tue, 16 Jul 2024 00:31:07 +0000
Message-ID: <306172.c2229732277@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172#issuecomment-2229732277
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 306172 --extra-nixpkgs-config
```nix
{
  allowAliases = false;
  allowBroken = false;
  allowUnfree = true;
  checkMeta = true;
  cudaSupport = true;
  cudaCapabilities = [ "7.5" ];
  packageOverrides =
    pkgs:
    let
      inherit (pkgs.lib.attrsets) recursiveUpdate updateManyAttrsByPath;
      inherit (pkgs.lib.lists) map;
      inherit (pkgs.lib.trivial) pipe;

      mkOverrides =
        {
          attrPaths,
          overrideMsgFn ? (pkg: "${pkg.name}: setting meta.broken = true"),
          overrideAttrsFnName ? "overrideAttrs",
          overrideAttrsFnArgAttrSet ? ({ meta.broken = true; }),
        }:
        # Allows currying
        packageSet:
        let
          updates = map (attrPath: {
            path = attrPath;
            update =
              pkg:
              let
                # Must use builtins.abort to fully stop evaluation instead of throwing an exception, which eval will catch
                overrideAttrsFn =
                  pkg.${overrideAttrsFnName}
                    or (builtins.abort "Package ${pkg.name} does not have the function ${overrideAttrsFnName} defined.");
                overrideAttrsFnArg =
                  prevAttrs: builtins.trace (overrideMsgFn pkg) recursiveUpdate prevAttrs overrideAttrsFnArgAttrSet;
              in
              overrideAttrsFn overrideAttrsFnArg;
          }) attrPaths;
        in
        updateManyAttrsByPath updates packageSet;

      usesRequireFile = [
        [ "airwave" ]
        [ "alephone-apotheosis-x" ]
        [ "andyetitmoves" ]
        [ "ciscoPacketTracer7" ]
        [ "ciscoPacketTracer8" ]
        [ "citrix_workspace" ]
        [ "citrix_workspace_23_11_0" ]
        [ "citrix_workspace_23_09_0" ]
        [ "citrix_workspace_24_02_0" ]
        [ "d1x-rebirth-full" ]
        [ "d2x-rebirth-full" ]
        [ "displaylink" ]
        [ "dxx-rebirth" ]
        [ "everspace" ]
        [ "houdini" ]
        [ "iaca_2_1" ]
        [ "iaca" ]
        [ "ib-tws" ]
        [ "ios-cross-compile" ]
        [ "javacard-devkit" ]
        [ "keeperrl" ]
        [ "kinect-audio-setup" ]
        [ "koboredux" ]
        [ "lattice-diamond" ]
        [ "liquidfun" ]
        [ "mathematica-cuda" ]
        [ "mathematica-webdoc-cuda" ]
        [ "mathematica-webdoc" ]
        [ "mathematica" ]
        [ "mathematica10" ]
        [ "mathematica11" ]
        [ "mathematica9" ]
        [ "oraclejdk" ]
        [ "oraclejdk11" ]
        [ "oraclejdk8" ]
        [ "oraclejre" ]
        [ "oraclejre8" ]
        [ "pixinsight" ]
        [ "planetary_annihilation" ]
        [ "rcu" ]
        [ "realvnc-vnc-viewer" ]
        [ "sm64ex-coop" ]
        [ "sm64ex" ]
        [ "snapdragon-profiler" ]
        [ "sqldeveloper" ]
        [ "upwork" ]
        [ "uqm" ]
        [ "ut1999" ]
        [ "vessel" ]
        [ "wechat-uos" ]
        [ "wolfram-engine" ]
        [ "wonderdraft" ]
        [ "worldofgoo" ]
        [ "wtk" ]
      ];

      brokenOnMaster = [
        [ "actiona" ]
        [
          "libsForQt5"
          "pix"
        ] # https://github.com/NixOS/nixpkgs/issues/317089
      ];

      # Packages which take an inordinate amount of time to build
      takesForeverToBuild = [ [ "elpa" ] ];

      longCheckPhasePythonExtension =
        _:
        mkOverrides {
          attrPaths = [
            [ "apricot-select" ]
            [ "botorch" ]
            [ "fairseq" ]
            [ "gpytorch" ]
            [ "linear-operator" ]
            [ "pgmpy" ]
            [ "torchsde" ]
            [ "tensordict" ]
          ];
          overrideMsgFn = (pkg: "${pkg.name}: setting doCheck = false");
          overrideAttrsFnName = "overridePythonAttrs";
          overrideAttrsFnArgAttrSet.doCheck = false;
        };

      # Packages built with buildPythonPackage that are broken
      brokenOnMasterPythonExtension =
        _:
        mkOverrides {
          attrPaths = [ ];
          overrideMsgFn = (pkg: "${pkg.name}: setting meta.broken = true");
          overrideAttrsFnName = "overridePythonAttrs";
          overrideAttrsFnArgAttrSet.meta.broken = true;
        };

      # Packages built with toPythonModule that are broken (they don't have overridePythonAttrs)
      brokenOnMasterPythonModuleExtension =
        _:
        mkOverrides {
          attrPaths = [
            [ "hoomd-blue" ] # https://github.com/NixOS/nixpkgs/issues/317307
          ];
          overrideMsgFn = (pkg: "${pkg.name}: setting meta.broken = true");
          overrideAttrsFnName = "overrideAttrs";
          overrideAttrsFnArgAttrSet.meta.broken = true;
        };
    in
    pipe pkgs [
      (mkOverrides { attrPaths = usesRequireFile ++ brokenOnMaster ++ takesForeverToBuild; })
      (updateManyAttrsByPath [
        {
          path = [ "pythonPackagesExtensions" ];
          update =
            pythonPackagesExtensions:
            pythonPackagesExtensions
            ++ [
              longCheckPhasePythonExtension
              brokenOnMasterPythonExtension
              brokenOnMasterPythonModuleExtension
            ];
        }
      ])
    ];
}
```
run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1065 packages failed to build:

- aitrack
- audiobookshelf
- cctag
- cctag.dev
- cctag.lib
- citrix_workspace_24_05_0
- cp2k
- cudaPackages.libcudss
- cudaPackages.libcudss.dev
- cudaPackages.libcudss.include
- cudaPackages.libcudss.lib
- cudaPackages.libcudss.static
- cudaPackages.nccl-tests
- cudaPackages_11.nccl-tests
- cudaPackages_11_4.nccl-tests
- cudaPackages_11_5.nccl-tests
- cudaPackages_11_6.nccl-tests
- cudaPackages_11_7.nccl-tests
- cudaPackages_12_0.libcudss
- cudaPackages_12_0.libcudss.dev
- cudaPackages_12_0.libcudss.include
- cudaPackages_12_0.libcudss.lib
- cudaPackages_12_0.libcudss.static
- cudaPackages_12_0.nccl-tests
- cudaPackages_12_1.libcudss
- cudaPackages_12_1.libcudss.dev
- cudaPackages_12_1.libcudss.include
- cudaPackages_12_1.libcudss.lib
- cudaPackages_12_1.libcudss.static
- cudaPackages_12_1.nccl-tests
- cudaPackages_12_2.libcudss
- cudaPackages_12_2.libcudss.dev
- cudaPackages_12_2.libcudss.include
- cudaPackages_12_2.libcudss.lib
- cudaPackages_12_2.libcudss.static
- cudaPackages_12_2.nccl-tests
- cudaPackages_12_3.libcudss
- cudaPackages_12_3.libcudss.dev
- cudaPackages_12_3.libcudss.include
- cudaPackages_12_3.libcudss.lib
- cudaPackages_12_3.libcudss.static
- cudaPackages_12_3.nccl-tests
- cudaPackages_12_4.libcudss
- cudaPackages_12_4.libcudss.dev
- cudaPackages_12_4.libcudss.include
- cudaPackages_12_4.libcudss.lib
- cudaPackages_12_4.libcudss.static
- cudaPackages_12_4.nccl-tests
- dcgm
- deface
- deface.dist
- digikam
- dlib
- easyocr (python312Packages.easyocr)
- easyocr.dist (python312Packages.easyocr.dist)
- envision
- escrotum
- escrotum.dist
- escrotum.man
- ffcast
- ffmpeg-full (ffmpeg_6-full)
- ffmpeg-full.bin (ffmpeg_6-full.bin)
- ffmpeg-full.data (ffmpeg_6-full.data)
- ffmpeg-full.dev (ffmpeg_6-full.dev)
- ffmpeg-full.doc (ffmpeg_6-full.doc)
- ffmpeg-full.lib (ffmpeg_6-full.lib)
- ffmpeg-full.man (ffmpeg_6-full.man)
- ffmpeg_4-full
- ffmpeg_4-full.bin
- ffmpeg_4-full.data
- ffmpeg_4-full.dev
- ffmpeg_4-full.doc
- ffmpeg_4-full.lib
- ffmpeg_4-full.man
- ffmpeg_5-full
- ffmpeg_5-full.bin
- ffmpeg_5-full.data
- ffmpeg_5-full.dev
- ffmpeg_5-full.doc
- ffmpeg_5-full.lib
- ffmpeg_5-full.man
- ffmpeg_7-full
- ffmpeg_7-full.bin
- ffmpeg_7-full.data
- ffmpeg_7-full.dev
- ffmpeg_7-full.doc
- ffmpeg_7-full.lib
- ffmpeg_7-full.man
- ffsubsync
- ffsubsync.dist
- flowblade
- frei0r
- frigate
- getdp
- gromacs
- gromacs.dev
- gromacs.man
- gromacsMpi (gromacsCudaMpi)
- gromacsMpi.dev (gromacsCudaMpi.dev)
- gromacsMpi.man (gromacsCudaMpi.man)
- gromacsPlumed
- gromacsPlumed.dev
- gromacsPlumed.man
- gruut (python312Packages.gruut)
- gruut.dist (python312Packages.gruut.dist)
- handbrake
- hikounomizu
- imagination
- jellyfin
- jellyfin-ffmpeg
- jellyfin-ffmpeg.bin
- jellyfin-ffmpeg.data
- jellyfin-ffmpeg.dev
- jellyfin-ffmpeg.doc
- jellyfin-ffmpeg.lib
- jellyfin-ffmpeg.man
- kdePackages.kdenlive
- kdePackages.kdenlive.debug
- kdePackages.kdenlive.dev
- kdePackages.kdenlive.devtools
- kdePackages.mlt
- kdePackages.mlt.dev
- koboldcpp
- krita
- krita-plugin-gmic
- libretranslate (python312Packages.libretranslate)
- libretranslate.dist (python312Packages.libretranslate.dist)
- libsForQt5.kdenlive
- libsForQt5.mauikit-imagetools
- libsForQt5.mlt
- libsForQt5.mlt.dev
- libsForQt5.soundkonverter
- libtensorflow (libtensorflow.python)
- liquidsoap
- livecaptions
- local-ai
- maa-assistant-arknights
- maa-cli
- magika (python312Packages.magika)
- magika.dist (python312Packages.magika.dist)
- manim (python312Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python312Packages.manim.dist)
- midivisualizer
- mistral-rs
- mlt
- mlt.dev
- mokuro
- mokuro.dist
- monado
- nomacs
- nomacs.man
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-ndi
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-rgb-levels-filter
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-webkitgtk
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- ocamlPackages.frei0r
- octopus
- olive-editor
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- open-webui
- open-webui.dist
- openai-whisper (python312Packages.openai-whisper)
- openai-whisper.dist (python312Packages.openai-whisper.dist)
- opencomposite-helper
- opensplat (opensplatWithCuda)
- opentrack
- openturns
- openvino
- openvino.python
- osm2pgsql
- peek
- petsc
- php81Extensions.pdlib
- php82Extensions.pdlib
- php83Extensions.pdlib
- pianotrans
- pianotrans.dist
- piper-phonemize
- piper-tts
- precice
- prometheus-dcgm-exporter
- pymol
- pymol.dist
- python311Packages.accelerate
- python311Packages.accelerate.dist
- python311Packages.aeppl
- python311Packages.aeppl.dist
- python311Packages.aesara
- python311Packages.aesara.dist
- python311Packages.aigpy
- python311Packages.aigpy.dist
- python311Packages.albumentations
- python311Packages.albumentations.dist
- python311Packages.aplpy
- python311Packages.aplpy.dist
- python311Packages.apptools
- python311Packages.apptools.dist
- python311Packages.apricot-select
- python311Packages.apricot-select.dist
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.arviz
- python311Packages.arviz.dist
- python311Packages.asteroid-filterbanks
- python311Packages.asteroid-filterbanks.dist
- python311Packages.atomman
- python311Packages.atomman.dist
- python311Packages.attacut
- python311Packages.attacut.dist
- python311Packages.auditok
- python311Packages.auditok.dist
- python311Packages.augmax
- python311Packages.augmax.dist
- python311Packages.awkward
- python311Packages.awkward.dist
- python311Packages.ax
- python311Packages.ax.dist
- python311Packages.baselines
- python311Packages.baselines.dist
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.blosc2
- python311Packages.blosc2.dist
- python311Packages.botorch
- python311Packages.botorch.dist
- python311Packages.chainer
- python311Packages.chainer.dist
- python311Packages.chex
- python311Packages.chex.dist
- python311Packages.chromadb
- python311Packages.chromadb.dist
- python311Packages.clean-fid
- python311Packages.clean-fid.dist
- python311Packages.cleanlab
- python311Packages.cleanlab.dist
- python311Packages.clip
- python311Packages.clip-anytorch
- python311Packages.clip-anytorch.dist
- python311Packages.clip.dist
- python311Packages.coffea
- python311Packages.coffea.dist
- python311Packages.compressai
- python311Packages.compressai.dist
- python311Packages.correctionlib
- python311Packages.correctionlib.dist
- python311Packages.ctranslate2
- python311Packages.ctranslate2.dist
- python311Packages.cvxpy
- python311Packages.cvxpy.dist
- python311Packages.dask-awkward
- python311Packages.dask-awkward.dist
- python311Packages.datashader
- python311Packages.datashader.dist
- python311Packages.dctorch
- python311Packages.dctorch.dist
- python311Packages.deepdish
- python311Packages.deepdish.dist
- python311Packages.deepwave
- python311Packages.deepwave.dist
- python311Packages.detectron2
- python311Packages.detectron2.dist
- python311Packages.diffusers
- python311Packages.diffusers.dist
- python311Packages.dlib
- python311Packages.dlib.dist
- python311Packages.dm-haiku
- python311Packages.dm-haiku.dist
- python311Packages.easyocr
- python311Packages.easyocr.dist
- python311Packages.edward
- python311Packages.edward.dist
- python311Packages.effdet
- python311Packages.effdet.dist
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.envisage
- python311Packages.envisage.dist
- python311Packages.equinox
- python311Packages.equinox.dist
- python311Packages.experiment-utilities
- python311Packages.experiment-utilities.dist
- python311Packages.ezyrb
- python311Packages.ezyrb.dist
- python311Packages.face-recognition
- python311Packages.face-recognition.dist
- python311Packages.facenet-pytorch
- python311Packages.facenet-pytorch.dist
- python311Packages.fairscale
- python311Packages.fairscale.dist
- python311Packages.fairseq
- python311Packages.fairseq.dist
- python311Packages.fastembed
- python311Packages.fastembed.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.ffcv
- python311Packages.ffcv.dist
- python311Packages.flammkuchen
- python311Packages.flammkuchen.dist
- python311Packages.flax
- python311Packages.flax.dist
- python311Packages.flyingsquid
- python311Packages.flyingsquid.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.funsor
- python311Packages.funsor.dist
- python311Packages.fvcore
- python311Packages.fvcore.dist
- python311Packages.glueviz
- python311Packages.glueviz.dist
- python311Packages.gpt-2-simple
- python311Packages.gpt-2-simple.dist
- python311Packages.gpytorch
- python311Packages.gpytorch.dist
- python311Packages.grad-cam
- python311Packages.grad-cam.dist
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.gradio-pdf
- python311Packages.gradio-pdf.dist
- python311Packages.gradio.dist
- python311Packages.gruut
- python311Packages.gruut.dist
- python311Packages.guidance
- python311Packages.guidance.dist
- python311Packages.ignite
- python311Packages.ignite.dist
- python311Packages.imagededup
- python311Packages.imagededup.dist
- python311Packages.imgcat
- python311Packages.imgcat.dist
- python311Packages.invisible-watermark
- python311Packages.invisible-watermark.dist
- python311Packages.iopath
- python311Packages.iopath.dist
- python311Packages.islpy
- python311Packages.islpy.dist
- python311Packages.jax
- python311Packages.jax.dist
- python311Packages.jaxlib (python311Packages.jaxlib-build ,python311Packages.jaxlibWithCuda)
- python311Packages.jaxlib.dist (python311Packages.jaxlib-build.dist ,python311Packages.jaxlibWithCuda.dist)
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.jmp
- python311Packages.jmp.dist
- python311Packages.julius
- python311Packages.julius.dist
- python311Packages.keras
- python311Packages.keras.dist
- python311Packages.kornia
- python311Packages.kornia.dist
- python311Packages.labelbox
- python311Packages.labelbox.dist
- python311Packages.langchain-chroma
- python311Packages.langchain-chroma.dist
- python311Packages.layoutparser
- python311Packages.layoutparser.dist
- python311Packages.libretranslate
- python311Packages.libretranslate.dist
- python311Packages.linear-operator
- python311Packages.linear-operator.dist
- python311Packages.lion-pytorch
- python311Packages.lion-pytorch.dist
- python311Packages.loopy
- python311Packages.loopy.dist
- python311Packages.magika
- python311Packages.magika.dist
- python311Packages.manga-ocr
- python311Packages.manga-ocr.dist
- python311Packages.manifest-ml
- python311Packages.manifest-ml.dist
- python311Packages.manim
- python311Packages.manim-slides
- python311Packages.manim-slides.dist
- python311Packages.manim.dist
- python311Packages.mayavi
- python311Packages.mayavi.dist
- python311Packages.mdtraj
- python311Packages.mdtraj.dist
- python311Packages.mlt
- python311Packages.mlt.dev
- python311Packages.mmcv
- python311Packages.mmcv.dist
- python311Packages.mmengine
- python311Packages.mmengine.dist
- python311Packages.moderngl-window
- python311Packages.moderngl-window.dist
- python311Packages.momepy
- python311Packages.momepy.dist
- python311Packages.monai
- python311Packages.monai.dist
- python311Packages.monty
- python311Packages.monty.dist
- python311Packages.mplhep
- python311Packages.mplhep.dist
- python311Packages.nanobind
- python311Packages.nanobind.dist
- python311Packages.nianet
- python311Packages.nianet.dist
- python311Packages.numpyro
- python311Packages.numpyro.dist
- python311Packages.objax
- python311Packages.objax.dist
- python311Packages.onnxruntime
- python311Packages.onnxruntime.dist
- python311Packages.open-clip-torch
- python311Packages.open-clip-torch.dist
- python311Packages.openai-whisper
- python311Packages.openai-whisper.dist
- python311Packages.opensfm
- python311Packages.opensfm.dist
- python311Packages.openturns
- python311Packages.openvino
- python311Packages.optax
- python311Packages.optax.dist
- python311Packages.optax.testsout
- python311Packages.optimum
- python311Packages.optimum.dist
- python311Packages.optuna
- python311Packages.optuna.dist
- python311Packages.orange3
- python311Packages.orange3.dist
- python311Packages.orbax-checkpoint
- python311Packages.orbax-checkpoint.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.outlines
- python311Packages.outlines.dist
- python311Packages.pandas-stubs
- python311Packages.pandas-stubs.dist
- python311Packages.pdf2docx
- python311Packages.pdf2docx.dist
- python311Packages.pdfplumber
- python311Packages.pdfplumber.dist
- python311Packages.peft
- python311Packages.peft.dist
- python311Packages.pgmpy
- python311Packages.pgmpy.dist
- python311Packages.piano-transcription-inference
- python311Packages.piano-transcription-inference.dist
- python311Packages.piper-phonemize
- python311Packages.piper-phonemize.dist
- python311Packages.pvextractor
- python311Packages.pvextractor.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.pyannote-pipeline
- python311Packages.pyannote-pipeline.dist
- python311Packages.pydicom-seg
- python311Packages.pydicom-seg.dist
- python311Packages.pydmd
- python311Packages.pydmd.dist
- python311Packages.pydub
- python311Packages.pydub.dist
- python311Packages.pyglet
- python311Packages.pyglet.dist
- python311Packages.pymatgen
- python311Packages.pymatgen.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.pyopencl
- python311Packages.pyopencl.dist
- python311Packages.pyprecice
- python311Packages.pyprecice.dist
- python311Packages.pyrender
- python311Packages.pyrender.dist
- python311Packages.pyro-ppl
- python311Packages.pyro-ppl.dist
- python311Packages.pyscf
- python311Packages.pyscf.dist
- python311Packages.pysilero-vad
- python311Packages.pysilero-vad.dist
- python311Packages.pyslurm
- python311Packages.pyslurm.dist
- python311Packages.pytensor
- python311Packages.pytensor.dist
- python311Packages.pytmx
- python311Packages.pytmx.dist
- python311Packages.pytorch-lightning
- python311Packages.pytorch-lightning.dist
- python311Packages.pytorch-metric-learning
- python311Packages.pytorch-metric-learning.dist
- python311Packages.pytorch-msssim
- python311Packages.pytorch-msssim.dist
- python311Packages.pytorch-pfn-extras
- python311Packages.pytorch-pfn-extras.dist
- python311Packages.qutip
- python311Packages.qutip.dist
- python311Packages.rapidocr-onnxruntime
- python311Packages.rapidocr-onnxruntime.dist
- python311Packages.reikna
- python311Packages.reikna.dist
- python311Packages.rerun-sdk
- python311Packages.rerun-sdk.dist
- python311Packages.resize-right
- python311Packages.resize-right.dist
- python311Packages.rising
- python311Packages.rising.dist
- python311Packages.rlcard
- python311Packages.rlcard.dist
- python311Packages.rotary-embedding-torch
- python311Packages.rotary-embedding-torch.dist
- python311Packages.safetensors
- python311Packages.safetensors.dist
- python311Packages.sasmodels
- python311Packages.sasmodels.dist
- python311Packages.scikit-survival
- python311Packages.scikit-survival.dist
- python311Packages.scikits-odes
- python311Packages.scikits-odes.dist
- python311Packages.sentence-transformers
- python311Packages.sentence-transformers.dist
- python311Packages.sfepy
- python311Packages.sfepy.dist
- python311Packages.shap
- python311Packages.shap.dist
- python311Packages.simple-dftd3
- python311Packages.simple-dftd3.dist
- python311Packages.skorch
- python311Packages.skorch.dist
- python311Packages.slicer
- python311Packages.slicer.dist
- python311Packages.snorkel
- python311Packages.snorkel.dist
- python311Packages.spectral-cube
- python311Packages.spectral-cube.dist
- python311Packages.speechbrain
- python311Packages.speechbrain.dist
- python311Packages.speechrecognition
- python311Packages.speechrecognition.dist
- python311Packages.stanza
- python311Packages.stanza.dist
- python311Packages.sumo
- python311Packages.sumo.dist
- python311Packages.tables
- python311Packages.tables.dist
- python311Packages.tensorboardx
- python311Packages.tensorboardx.dist
- python311Packages.tensordict
- python311Packages.tensordict.dist
- python311Packages.tensorflow (python311Packages.tensorflow-build ,python311Packages.tensorflowWithCuda)
- python311Packages.tensorflow-bin
- python311Packages.tensorflow-bin.dist
- python311Packages.tensorflow.dist (python311Packages.tensorflow-build.dist ,python311Packages.tensorflowWithCuda.dist)
- python311Packages.tensorflow-probability
- python311Packages.tensorflow-probability.dist
- python311Packages.tensorrt
- python311Packages.tensorrt.dist
- python311Packages.test-tube
- python311Packages.test-tube.dist
- python311Packages.tf-keras
- python311Packages.tf-keras.dist
- python311Packages.tflearn
- python311Packages.tflearn.dist
- python311Packages.timm
- python311Packages.timm.dist
- python311Packages.tinygrad
- python311Packages.tinygrad.dist
- python311Packages.torch (python311Packages.torchWithCuda ,python311Packages.torchWithoutRocm)
- python311Packages.torch-audiomentations
- python311Packages.torch-audiomentations.dist
- python311Packages.torch-bin
- python311Packages.torch-bin.dist
- python311Packages.torch-pitch-shift
- python311Packages.torch-pitch-shift.dist
- python311Packages.torch-tb-profiler
- python311Packages.torch-tb-profiler.dist
- python311Packages.torch.cxxdev (python311Packages.torchWithCuda.cxxdev ,python311Packages.torchWithoutRocm.cxxdev)
- python311Packages.torch.dev (python311Packages.torchWithCuda.dev ,python311Packages.torchWithoutRocm.dev)
- python311Packages.torch.dist (python311Packages.torchWithCuda.dist ,python311Packages.torchWithoutRocm.dist)
- python311Packages.torch.lib (python311Packages.torchWithCuda.lib ,python311Packages.torchWithoutRocm.lib)
- python311Packages.torchaudio
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python311Packages.torchaudio.dist
- python311Packages.torchdiffeq
- python311Packages.torchdiffeq.dist
- python311Packages.torchinfo
- python311Packages.torchinfo.dist
- python311Packages.torchio
- python311Packages.torchio.dist
- python311Packages.torchlibrosa
- python311Packages.torchlibrosa.dist
- python311Packages.torchmetrics
- python311Packages.torchmetrics.dist
- python311Packages.torchsde
- python311Packages.torchsde.dist
- python311Packages.torchsnapshot
- python311Packages.torchsnapshot.dist
- python311Packages.torchsummary
- python311Packages.torchsummary.dist
- python311Packages.torchvision
- python311Packages.torchvision-bin
- python311Packages.torchvision-bin.dist
- python311Packages.torchvision.dist
- python311Packages.trainer
- python311Packages.trainer.dist
- python311Packages.transformers
- python311Packages.transformers.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist
- python311Packages.ttach
- python311Packages.ttach.dist
- python311Packages.txtai
- python311Packages.txtai.dist
- python311Packages.uproot
- python311Packages.uproot.dist
- python311Packages.vector
- python311Packages.vector.dist
- python311Packages.vllm
- python311Packages.vllm.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist
- python311Packages.webdataset
- python311Packages.webdataset.dist
- python311Packages.xformers
- python311Packages.xformers.dist
- python311Packages.xgboost
- python311Packages.xgboost.dist
- python311Packages.ydata-profiling
- python311Packages.ydata-profiling.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.aigpy
- python312Packages.aigpy.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.aplpy
- python312Packages.aplpy.dist
- python312Packages.apptools
- python312Packages.apptools.dist
- python312Packages.apricot-select
- python312Packages.apricot-select.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.asteroid-filterbanks
- python312Packages.asteroid-filterbanks.dist
- python312Packages.atomman
- python312Packages.atomman.dist
- python312Packages.attacut
- python312Packages.attacut.dist
- python312Packages.auditok
- python312Packages.auditok.dist
- python312Packages.augmax
- python312Packages.augmax.dist
- python312Packages.autofaiss
- python312Packages.autofaiss.dist
- python312Packages.awkward
- python312Packages.awkward.dist
- python312Packages.ax
- python312Packages.ax.dist
- python312Packages.bitsandbytes
- python312Packages.bitsandbytes.dist
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.blosc2
- python312Packages.blosc2.dist
- python312Packages.botorch
- python312Packages.botorch.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.clean-fid
- python312Packages.clean-fid.dist
- python312Packages.clip
- python312Packages.clip-anytorch
- python312Packages.clip-anytorch.dist
- python312Packages.clip.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python312Packages.ctranslate2
- python312Packages.ctranslate2.dist
- python312Packages.cvxpy
- python312Packages.cvxpy.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dctorch
- python312Packages.dctorch.dist
- python312Packages.deepdish
- python312Packages.deepdish.dist
- python312Packages.deepwave
- python312Packages.deepwave.dist
- python312Packages.detectron2
- python312Packages.detectron2.dist
- python312Packages.diffusers
- python312Packages.diffusers.dist
- python312Packages.dlib
- python312Packages.dlib.dist
- python312Packages.effdet
- python312Packages.effdet.dist
- python312Packages.envisage
- python312Packages.envisage.dist
- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.ezyrb
- python312Packages.ezyrb.dist
- python312Packages.face-recognition
- python312Packages.face-recognition.dist
- python312Packages.facenet-pytorch
- python312Packages.facenet-pytorch.dist
- python312Packages.fairscale
- python312Packages.fairscale.dist
- python312Packages.fairseq
- python312Packages.fairseq.dist
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.flammkuchen
- python312Packages.flammkuchen.dist
- python312Packages.flyingsquid
- python312Packages.flyingsquid.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.funsor
- python312Packages.funsor.dist
- python312Packages.fvcore
- python312Packages.fvcore.dist
- python312Packages.glueviz
- python312Packages.glueviz.dist
- python312Packages.gpytorch
- python312Packages.gpytorch.dist
- python312Packages.grad-cam
- python312Packages.grad-cam.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.graspologic
- python312Packages.graspologic.dist
- python312Packages.guidance
- python312Packages.guidance.dist
- python312Packages.gumath
- python312Packages.gumath.dist
- python312Packages.hyppo
- python312Packages.hyppo.dist
- python312Packages.ignite
- python312Packages.ignite.dist
- python312Packages.imagededup
- python312Packages.imagededup.dist
- python312Packages.invisible-watermark
- python312Packages.invisible-watermark.dist
- python312Packages.iopath
- python312Packages.iopath.dist
- python312Packages.jax
- python312Packages.jax.dist
- python312Packages.jaxlib (python312Packages.jaxlib-build ,python312Packages.jaxlibWithCuda)
- python312Packages.jaxlib.dist (python312Packages.jaxlib-build.dist ,python312Packages.jaxlibWithCuda.dist)
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.jmp
- python312Packages.jmp.dist
- python312Packages.julius
- python312Packages.julius.dist
- python312Packages.kornia
- python312Packages.kornia.dist
- python312Packages.labelbox
- python312Packages.labelbox.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.linear-operator
- python312Packages.linear-operator.dist
- python312Packages.lion-pytorch
- python312Packages.lion-pytorch.dist
- python312Packages.manga-ocr
- python312Packages.manga-ocr.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.manim-slides
- python312Packages.manim-slides.dist
- python312Packages.mdtraj
- python312Packages.mdtraj.dist
- python312Packages.mlt
- python312Packages.mlt.dev
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.moderngl-window
- python312Packages.moderngl-window.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.monai
- python312Packages.monai.dist
- python312Packages.monty
- python312Packages.monty.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.nianet
- python312Packages.nianet.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.onnxruntime
- python312Packages.onnxruntime.dist
- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.opensfm
- python312Packages.opensfm.dist
- python312Packages.openturns
- python312Packages.openvino
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout
- python312Packages.optimum
- python312Packages.optimum.dist
- python312Packages.optuna
- python312Packages.optuna.dist
- python312Packages.orange3
- python312Packages.orange3.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.pgmpy
- python312Packages.pgmpy.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.picos
- python312Packages.picos.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python312Packages.pvextractor
- python312Packages.pvextractor.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.pydicom-seg
- python312Packages.pydicom-seg.dist
- python312Packages.pydmd
- python312Packages.pydmd.dist
- python312Packages.pydub
- python312Packages.pydub.dist
- python312Packages.pyglet
- python312Packages.pyglet.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python312Packages.pyro-ppl
- python312Packages.pyro-ppl.dist
- python312Packages.pyscf
- python312Packages.pyscf.dist
- python312Packages.pysilero-vad
- python312Packages.pysilero-vad.dist
- python312Packages.pyslurm
- python312Packages.pyslurm.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist
- python312Packages.pytorch-lightning
- python312Packages.pytorch-lightning.dist
- python312Packages.pytorch-metric-learning
- python312Packages.pytorch-metric-learning.dist
- python312Packages.pytorch-msssim
- python312Packages.pytorch-msssim.dist
- python312Packages.pytorch-pfn-extras
- python312Packages.pytorch-pfn-extras.dist
- python312Packages.qutip
- python312Packages.qutip.dist
- python312Packages.rapidocr-onnxruntime
- python312Packages.rapidocr-onnxruntime.dist
- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- python312Packages.resize-right
- python312Packages.resize-right.dist
- python312Packages.rising
- python312Packages.rising.dist
- python312Packages.rotary-embedding-torch
- python312Packages.rotary-embedding-torch.dist
- python312Packages.safetensors
- python312Packages.safetensors.dist
- python312Packages.scikit-survival
- python312Packages.scikit-survival.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.shap
- python312Packages.shap.dist
- python312Packages.simple-dftd3
- python312Packages.simple-dftd3.dist
- python312Packages.skorch
- python312Packages.skorch.dist
- python312Packages.slicer
- python312Packages.slicer.dist
- python312Packages.snorkel
- python312Packages.snorkel.dist
- python312Packages.spectral-cube
- python312Packages.spectral-cube.dist
- python312Packages.speechbrain
- python312Packages.speechbrain.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.tables
- python312Packages.tables.dist
- python312Packages.tensorboardx
- python312Packages.tensorboardx.dist
- python312Packages.tensorrt
- python312Packages.tensorrt.dist
- python312Packages.test-tube
- python312Packages.test-tube.dist
- python312Packages.timm
- python312Packages.timm.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch (python312Packages.torchWithCuda ,python312Packages.torchWithoutRocm)
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torch-pitch-shift
- python312Packages.torch-pitch-shift.dist
- python312Packages.torch-tb-profiler
- python312Packages.torch-tb-profiler.dist
- python312Packages.torch.cxxdev (python312Packages.torchWithCuda.cxxdev ,python312Packages.torchWithoutRocm.cxxdev)
- python312Packages.torch.dev (python312Packages.torchWithCuda.dev ,python312Packages.torchWithoutRocm.dev)
- python312Packages.torch.dist (python312Packages.torchWithCuda.dist ,python312Packages.torchWithoutRocm.dist)
- python312Packages.torch.lib (python312Packages.torchWithCuda.lib ,python312Packages.torchWithoutRocm.lib)
- python312Packages.torchaudio
- python312Packages.torchaudio.dist
- python312Packages.torchdiffeq
- python312Packages.torchdiffeq.dist
- python312Packages.torchinfo
- python312Packages.torchinfo.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.torchmetrics
- python312Packages.torchmetrics.dist
- python312Packages.torchsde
- python312Packages.torchsde.dist
- python312Packages.torchsummary
- python312Packages.torchsummary.dist
- python312Packages.torchvision
- python312Packages.torchvision.dist
- python312Packages.trainer
- python312Packages.trainer.dist
- python312Packages.transformers
- python312Packages.transformers.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python312Packages.ttach
- python312Packages.ttach.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python312Packages.vector
- python312Packages.vector.dist
- python312Packages.vllm
- python312Packages.vllm.dist
- python312Packages.webdataset
- python312Packages.webdataset.dist
- python312Packages.wrf-python
- python312Packages.wrf-python.dist
- python312Packages.xformers
- python312Packages.xformers.dist
- python312Packages.xgboost
- python312Packages.xgboost.dist
- python312Packages.ydata-profiling
- python312Packages.ydata-profiling.dist
- rabbit
- rabbit.dist
- rclip
- rclip.dist
- restream
- rocmPackages_5.rocprofiler
- rofi-screenshot
- rtabmap
- saga
- sdrangel
- shotcut
- sirius
- sirius.dev
- sqlite-vss
- suitesparse_4_4
- synfigstudio
- tabby
- tidal-dl
- tidal-dl.dist
- tone
- vokoscreen
- waifu2x-converter-cpp
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wlr-layout-ui
- wlr-layout-ui.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
- xgboost (xgboostWithCuda)
- xpano
- zfp

4716 packages built: (pruned due to comment length limit)
