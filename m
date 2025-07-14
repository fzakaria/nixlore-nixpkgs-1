From: "VictorEngmarkHexagon" <VictorEngmarkHexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: calibre
Date: Mon, 14 Jul 2025 14:27:48 +0000
Message-ID: <420293.c3069821367@nixpkgs.nixlore.dev>
In-Reply-To: <420293@nixpkgs.nixlore.dev>
References: <420293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420293#issuecomment-3069821367
X-GitHub-Login: VictorEngmarkHexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing to build for me on recent nixos-25.05 (3016b4b15d13f3089db8a41ef937b13a9e33a8df) when referenced in the Home Manager user `packages` list:
```console
❯ sudo nixos-rebuild switch --flake ".#$(hostname)" --print-build-logs
[…]
calibre> test_split_into_sentences (calibre.utils.icu_test.TestICU.test_split_into_sentences) ... ok [0.0 s]
calibre> test_recipe_browser_qt (calibre.scraper.test_fetch_backend.TestFetchBackend.test_recipe_browser_qt) ... Fontconfig error: Cannot load default config file: No such file: (null)
calibre> ok [0.6 s]
calibre> test_recipe_browser_webengine (calibre.scraper.test_fetch_backend.TestFetchBackend.test_recipe_browser_webengine) ... QRhiGles2: Failed to create temporary context
calibre> QRhiGles2: Failed to create context
calibre> This plugin does not support createPlatformVulkanInstance
calibre> QVulkanInstance: Failed to initialize Vulkan
calibre> Unable to detect GPU vendor.
calibre> [21428:21440:0714/142707.526574:ERROR:bus.cc(407)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
calibre> Fontconfig error: Cannot load default config file: No such file: (null)
calibre> [21428:21446:0714/142707.528390:ERROR:angle_platform_impl.cc(44)] Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
calibre> ERR: Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
calibre> [21428:21446:0714/142707.528399:ERROR:gl_display.cc(497)] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
calibre> [21428:21446:0714/142707.528400:ERROR:gl_display.cc(767)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
calibre> [21428:21446:0714/142707.528411:ERROR:angle_platform_impl.cc(44)] Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
calibre> ERR: Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
calibre> [21428:21446:0714/142707.528412:ERROR:gl_display.cc(497)] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
calibre> [21428:21446:0714/142707.528414:ERROR:gl_display.cc(767)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
calibre> [21428:21446:0714/142707.528415:ERROR:gl_display.cc(801)] Initialization of all EGL display types failed.
calibre> [21428:21446:0714/142707.528416:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
calibre> [21428:21446:0714/142707.528444:ERROR:angle_platform_impl.cc(44)] Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
calibre> ERR: Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
calibre> [21428:21446:0714/142707.528446:ERROR:gl_display.cc(497)] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
calibre> [21428:21446:0714/142707.528447:ERROR:gl_display.cc(767)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
calibre> [21428:21446:0714/142707.528452:ERROR:angle_platform_impl.cc(44)] Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
calibre> ERR: Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
calibre> [21428:21446:0714/142707.528453:ERROR:gl_display.cc(497)] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
calibre> [21428:21446:0714/142707.528454:ERROR:gl_display.cc(767)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
calibre> [21428:21446:0714/142707.528455:ERROR:gl_display.cc(801)] Initialization of all EGL display types failed.
calibre> [21428:21446:0714/142707.528456:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
calibre> GLOzone not found for unknown
calibre> Received signal 6
calibre> #0 0x7fffe6e5b8c5 base::debug::CollectStackTrace()
calibre> #1 0x7fffe6e3ef06 base::debug::StackTrace::StackTrace()
calibre> #2 0x7fffe6e5c0b9 base::debug::(anonymous namespace)::StackDumpSignalHandler()
calibre> #3 0x7ffff74414b0 (/nix/store/zdpby3l6azi78sl83cpad2qjpfj25aqx-glibc-2.40-66/lib/libc.so.6+0x414af)
calibre> #4 0x7ffff7499d1c __pthread_kill_implementation
calibre> #5 0x7ffff7441406 __GI_raise
calibre> #6 0x7ffff742893a __GI_abort
calibre> #7 0x7ffff16d43c1 qAbort()
calibre> #8 0x7ffff172a0f9 qt_message()
calibre> #9 0x7ffff16d5996 QMessageLogger::fatal()
calibre> #10 0x7fffe1f41c02 QtWebEngineCore::SurfaceFactoryQt::GetGLOzone()
calibre> #11 0x7fffe867080f gl::init::CreateGLContext()
calibre> #12 0x7fffe92587bd gpu::GpuChannelManager::GetSharedContextState()
calibre> #13 0x7fffe9267452 gpu::SharedImageStub::Initialize()
calibre> #14 0x7fffe9267777 gpu::SharedImageStub::Create()
calibre> #15 0x7fffe924cea6 gpu::GpuChannel::CreateSharedImageStub()
calibre> #16 0x7fffe924fc1f gpu::GpuChannel::Create()
calibre> #17 0x7fffe92549c0 gpu::GpuChannelManager::EstablishChannel()
calibre> #18 0x7fffe95a6197 viz::GpuServiceImpl::EstablishGpuChannel()
calibre> #19 0x7fffe959d409 base::internal::Invoker<>::RunOnce()
calibre> #20 0x7fffe6dc8de5 base::TaskAnnotator::RunTaskImpl()
calibre> #21 0x7fffe6df21c0 base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoWorkImpl()
calibre> #22 0x7fffe6df336f base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoWork()
calibre> #23 0x7fffe6d672cc base::MessagePumpDefault::Run()
calibre> #24 0x7fffe6df141a base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::Run()
calibre> #25 0x7fffe6da2589 base::RunLoop::Run()
calibre> #26 0x7fffe6e1955c base::Thread::ThreadMain()
calibre> #27 0x7fffe6e38429 base::(anonymous namespace)::ThreadFunc()
calibre> #28 0x7ffff7497ea3 start_thread
calibre> #29 0x7ffff751bdfc __clone3
calibre>   r8: 0000000000000000  r9: 0000000000000000 r10: 0000000000000008 r11: 0000000000000246
calibre>  r12: 00007fffb5ff93f0 r13: 0000000000000006 r14: 0000000000000000 r15: 00007fffef17b570
calibre>   di: 00000000000053b4  si: 00000000000053c6  bp: 00007fffb5ffb6c0  bx: 00000000000053c6
calibre>   dx: 0000000000000006  ax: 0000000000000000  cx: 00007ffff7499d1c  sp: 00007fffb5ff92d0
calibre>   ip: 00007ffff7499d1c efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
calibre>  trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
calibre> [end of stack trace]
```
After printing this it hangs, seemingly indefinitely, so setting ` nixpkgs.config.allowBroken = true` doesn't help.

Workaround which disables the relevant test:
```
  nixpkgs.overlays = [
    (_final: prev: {
      calibre = prev.calibre.overrideAttrs {
        installCheckPhase = ''
          runHook preInstallCheck

          ETN='--exclude-test-name'
          EXCLUDED_FLAGS=(
            $ETN 'test_7z'  # we don't include 7z support
            $ETN 'test_zstd'  # we don't include zstd support
            $ETN 'test_qt'  # we don't include svg or webp support
            $ETN 'test_import_of_all_python_modules'  # explores actual file paths, gets confused
            $ETN 'test_websocket_basic'  # flakey
            $ETN 'test_recipe_browser_webengine'  # QRhiGles2: Failed to create temporary context
            $ETN 'test_unrar'
          )

          python setup.py test ''${EXCLUDED_FLAGS[@]}

          runHook postInstallCheck
        '';
      };
    })
  ];
```
