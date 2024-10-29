From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Tue, 29 Oct 2024 00:43:56 +0000
Message-ID: <341219.c2442939124@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2442939124
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

factorio is now crashing on steam for me after updating my flake, can anyone test if its because of this?
```
$ cat ~/.factorio/factorio-current.log 
   0.000 2024-10-29 02:07:39; Factorio 2.0.11 (build 79682, linux64, steam, space-age)
   0.041 Operating system: Linux (NixOS 24.11)
   0.000 Initializing Steam API.
   0.041 Program arguments: "/home/uri/.local/share/Steam/steamapps/common/Factorio/bin/x64/factorio" 
   0.041 Config path: /home/uri/.factorio/config/config.ini
   0.041 Read data path: /home/uri/.local/share/Steam/steamapps/common/Factorio/data
   0.041 Write data path: /home/uri/.factorio [446399/2335172MB]
   0.041 Binaries path: /home/uri/.local/share/Steam/steamapps/common/Factorio/bin
   0.109 System info: [CPU: AMD Ryzen 7 7700 8-Core Processor, 16 cores, RAM: 31205 MB]
   0.109 Environment: DISPLAY=:0 WAYLAND_DISPLAY=wayland-0 DESKTOP_SESSION=plasma XDG_SESSION_DESKTOP=KDE XDG_CURRENT_DESKTOP=KDE SDL_VIDEODRIVER=<unset> __GL_FSAA_MODE=<unset> __GL_LOG_MAX_ANISO=<unset> __GL_SYNC_TO_VBLANK=<unset> __GL_SORT_FBCONFIGS=<unset> __GL_YIELD=<unset>
   0.135 Display options: [FullScreen: true] [VSync: true] [UIScale: automatic (100.0%)] [Native DPI: true] [Screen: 255] [Special: lmw] [Lang: en]
   2.074 Video driver: x11
   2.074 Available displays: 1
   2.074  [0]: HDMI-A-1 27" - {[0,0], 2560x1440, SDL_PIXELFORMAT_RGB888, 144Hz}
   2.109 Error SDLWindow.cpp:221: Failed to create an application window. SDL_Error: Couldn't find matching GLX visual
   2.109 Error Util.cpp:81: Failed to create an application window. SDL_Error: Couldn't find matching GLX visual
   2.115 Error CrashHandler.cpp:641: Received SIGSEGV
Factorio crashed. Generating symbolized stacktrace, please wait ...
/tmp/factorio-build-wNHLhy/src/Util/StacktraceToStream.cpp (52): walkStackAndPrintToStream
/tmp/factorio-build-wNHLhy/src/Util/StacktraceToStream.cpp (60): Util::printStacktraceToStream(WriteStream&)
/tmp/factorio-build-wNHLhy/src/Util/Logger.cpp (334): Logger::writeStacktrace(WriteStream*, StackTraceInfo*)
/tmp/factorio-build-wNHLhy/src/Util/Logger.cpp (379): Logger::logStacktrace(StackTraceInfo*)
/tmp/factorio-build-wNHLhy/src/Util/CrashHandler.cpp (183): CrashHandler::writeStackTrace(CrashHandler::CrashReason)
/tmp/factorio-build-wNHLhy/src/Util/CrashHandler.cpp (644): CrashHandler::commonSignalHandler(int)
/tmp/factorio-build-wNHLhy/src/Util/CrashHandler.cpp (652): CrashHandler::SignalHandler(int)
0x7f922c42761f
__GI_____strtoll_l_internal
/tmp/factorio-build-wNHLhy/libraries/SDL2/src/video/wayland/SDL_waylandmessagebox.c (103): get_zenity_version
/tmp/factorio-build-wNHLhy/libraries/SDL2/src/video/wayland/SDL_waylandmessagebox.c (137): Wayland_ShowMessageBox
/tmp/factorio-build-wNHLhy/libraries/SDL2/src/video/SDL_video.c (4476): SDL_ShowMessageBox
/tmp/factorio-build-wNHLhy/libraries/SDL2/src/video/SDL_video.c (4422): SDL_ShowMessageBox
/tmp/factorio-build-wNHLhy/libraries/SDL2/src/video/SDL_video.c (4540): SDL_ShowSimpleMessageBox
/tmp/factorio-build-wNHLhy/src/MessageDialog.cpp (217): MessageDialog::showError(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
/tmp/factorio-build-wNHLhy/src/Util/Util.cpp (83): Util::showUrgentError(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
/tmp/factorio-build-wNHLhy/src/Util/Util.cpp (76): Util::showUrgentError(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
/tmp/factorio-build-wNHLhy/src/MainLoop.cpp (540): MainLoop::run(Filesystem::Path const&, Filesystem::Path const&, bool, bool, std::function<void ()>, Filesystem::Path const&, MainLoop::HeavyMode)
/tmp/factorio-build-wNHLhy/src/Main.cpp (1325): fmain(int, char**)
/tmp/factorio-build-wNHLhy/src/Main.cpp (1347): main
__libc_start_call_main
__libc_start_main_alias_1
_start
0xffffffffffffffff
Stack trace logging done
   3.213 Error Util.cpp:95: Unexpected error occurred. If you're running the latest version of the game you can help us solve the problem by posting the contents of the log file on the Factorio forums.
Please also include the save file(s), any mods you may be using, and any steps you know of to reproduce the crash.
```
