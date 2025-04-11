From: "cpick" <cpick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wezterm: toast notifications fail or crash on macOS
Date: Fri, 11 Apr 2025 04:15:51 +0000
Message-ID: <397866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397866
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

WezTerm [supports toast notifications](https://github.com/wezterm/wezterm/issues/489) via OSC 9 or OSC 777 escape sequences.  However, depending on how WezTerm was started on macOS, the notifications either fail to appear or WezTerm crashes.

I'm running Sequoia 15.3.2 on a M4 Pro (arm64) and have installed WezTerm via home-manager (via nix-darwin).
```sh
$ wezterm --version
wezterm 0-unstable-2025-02-23
$ jq -r .nodes.nixpkgs.locked.rev flake.lock
6a39c6e495eefabc935d8ddf66aa45d85b85fa3f
```
### Steps to reproduce

## Launch via Application (WezTerm crashes)

1. Launch `~/Applications/Home\ Manager\ Apps/WezTerm.app`
2. Within WezTerm run `printf "\e]9;%s\e\\" "hello there"`
3. WezTerm immediately crashes (see logs below for Apple's generated Problem Report)

## Run via CLI (toast fails and WezTerm logs error)
1. Run WezTerm via `~/Applications/Home\ Manager\ Apps/WezTerm.app/wezterm`
2. Within WezTerm run `printf "\e]9;%s\e\\" "hello there"`
3. No toast appears and the debug overlay contains:
> Debug Overlay
wezterm version: 0-unstable-2025-02-23 aarch64-apple-darwin
Window Environment: macOS 15.3.2 (24D81)
Lua Version: Lua 5.4
OpenGL: Apple M4 Pro 4.1 Metal - 89.3
Enter lua statements or expressions and hit Enter.
Press ESC or CTRL-D to exit
22:27:59.338 ERROR wezterm_toast_notification::macos > requestAuthorization status=NO The operation couldn’t be completed. (UNErrorDomain error 1.) None. Note that the application must be code-signed for UNUserNotificationCenter to work
22:27:59.338 ERROR wezterm_toast_notification::macos > notif failed The operation couldn’t be completed. (UNErrorDomain error 1.) None. Note that the application must be code-signed for UNUserNotificationCenter to work

### Expected behaviour

macOS should display a toast notification

### Screenshots

_No response_

### Relevant log output
```console
-------------------------------------
Translated Report (Full Report Below)
-------------------------------------

Process:               wezterm-gui [96589]
Path:                  /Volumes/VOLUME/*/wezterm-gui
Identifier:            wezterm-gui
Version:               ???
Code Type:             ARM-64 (Native)
Parent Process:        launchd [1]
User ID:               501

Date/Time:             2025-04-11 00:10:13.7248 -0400
OS Version:            macOS 15.3.2 (24D81)
Report Version:        12
Anonymous UUID:        5D4FA808-8CE4-A3D9-727E-87A256D2C6BA

Sleep/Wake UUID:       6CFFEC00-340D-4020-B90B-9B4FE874843E

Time Awake Since Boot: 1400000 seconds
Time Since Wake:       16405 seconds

System Integrity Protection: enabled

Crashed Thread:        0  main  Dispatch queue: com.apple.main-thread

Exception Type:        EXC_CRASH (SIGABRT)
Exception Codes:       0x0000000000000000, 0x0000000000000000

Termination Reason:    Namespace SIGNAL, Code 6 Abort trap: 6
Terminating Process:   wezterm-gui [96589]

Application Specific Information:
abort() called


Thread 0 Crashed:: main Dispatch queue: com.apple.main-thread
0   libsystem_kernel.dylib        	       0x182daf720 __pthread_kill + 8
1   libsystem_pthread.dylib       	       0x182de7f70 pthread_kill + 288
2   libsystem_c.dylib             	       0x182cf4908 abort + 128
3   libc++abi.dylib               	       0x182d9e44c abort_message + 132
4   libc++abi.dylib               	       0x182d8ca40 demangling_terminate_handler() + 348
5   libobjc.A.dylib               	       0x182a353e4 _objc_terminate() + 156
6   libc++abi.dylib               	       0x182d9d710 std::__terminate(void (*)()) + 16
7   libc++abi.dylib               	       0x182d9d6b4 std::terminate() + 108
8   libdispatch.dylib             	       0x182c355c8 _dispatch_client_callout + 40
9   libdispatch.dylib             	       0x182c36e00 _dispatch_once_callout + 32
10  UserNotifications             	       0x190782ec0 +[UNUserNotificationCenter currentNotificationCenter] + 156
11  wezterm-gui                   	       0x1056a7244 objc2_user_notifications::generated::__UNUserNotificationCenter::UNUserNotificationCenter::currentNotificationCenter::h47c721130f09efaa + 152
12  wezterm-gui                   	       0x1056a020c std::sync::poison::once::Once::call_once::_$u7b$$u7b$closure$u7d$$u7d$::he253d293e8981808 + 36
13  wezterm-gui                   	       0x10604f6d0 std::sys::sync::once::queue::Once::call::h93034df32e4fd11f + 532
14  wezterm-gui                   	       0x1056a0694 std::sync::poison::once::Once::call_once::_$u7b$$u7b$closure$u7d$$u7d$::hecd3d0de0ed922ed + 1132
15  wezterm-gui                   	       0x10604f6d0 std::sys::sync::once::queue::Once::call::h93034df32e4fd11f + 532
16  wezterm-gui                   	       0x1056a1364 wezterm_toast_notification::macos::show_notif::h6d114722d186ad79 + 964
17  wezterm-gui                   	       0x1056a1e34 wezterm_toast_notification::show::ha5e97ad270427efa + 24
18  wezterm-gui                   	       0x1056a2208 wezterm_toast_notification::persistent_toast_notification::hb15a9674d770feeb + 252
19  wezterm-gui                   	       0x104a16fe0 wezterm_gui::frontend::GuiFrontEnd::try_new::_$u7b$$u7b$closure$u7d$$u7d$::ha698bb4aeec6c6d1 + 1428
20  wezterm-gui                   	       0x105265428 hashbrown::map::HashMap$LT$K$C$V$C$S$C$A$GT$::retain::hbf1413724f5bc98c + 796
21  wezterm-gui                   	       0x1052a6cf0 mux::Mux::notify::h10d75e0a86613360 + 60
22  wezterm-gui                   	       0x1051d957c _$LT$mux..localpane..LocalPaneNotifHandler$u20$as$u20$wezterm_term..terminal..AlertHandler$GT$::alert::_$u7b$$u7b$closure$u7d$$u7d$::haef034b8edec96f9 + 312
23  wezterm-gui                   	       0x1051c83d0 async_task::raw::RawTask$LT$F$C$T$C$S$C$M$GT$::run::hb3bd718ba59de625 + 228
24  wezterm-gui                   	       0x1053b7474 window::spawn::SpawnQueue::run::h42565c2d3d837e54 + 880
25  wezterm-gui                   	       0x1053b787c window::spawn::SpawnQueue::trigger::h39213bedfbce3652 + 52
26  CoreFoundation                	       0x182ecfbe8 __CFRUNLOOP_IS_CALLING_OUT_TO_AN_OBSERVER_CALLBACK_FUNCTION__ + 36
27  CoreFoundation                	       0x182ecfad4 __CFRunLoopDoObservers + 552
28  CoreFoundation                	       0x182ecf440 __CFRunLoopRun + 1616
29  CoreFoundation                	       0x182ece734 CFRunLoopRunSpecific + 588
30  HIToolbox                     	       0x18e43d530 RunCurrentEventLoopInMode + 292
31  HIToolbox                     	       0x18e443348 ReceiveNextEventCommon + 676
32  HIToolbox                     	       0x18e443508 _BlockUntilNextEventMatchingListInModeWithFilter + 76
33  AppKit                        	       0x186a46848 _DPSNextEvent + 660
34  AppKit                        	       0x1873acc24 -[NSApplication(NSEventRouting) _nextEventMatchingEventMask:untilDate:inMode:dequeue:] + 688
35  AppKit                        	       0x186a39874 -[NSApplication run] + 480
36  wezterm-gui                   	       0x1053c99f4 _$LT$window..os..macos..connection..Connection$u20$as$u20$window..connection..ConnectionOps$GT$::run_message_loop::hf731ce822874a5e4 + 24
37  wezterm-gui                   	       0x10494d604 wezterm_gui::run_terminal_gui::h4798b2a6b3a37eec + 2760
38  wezterm-gui                   	       0x10494f378 wezterm_gui::main::h40b3e5a05425062e + 4688
39  wezterm-gui                   	       0x1047bb1c4 std::sys::backtrace::__rust_begin_short_backtrace::hdf1788d78bcb9aa4 + 12
40  wezterm-gui                   	       0x10488e6e4 std::rt::lang_start::_$u7b$$u7b$closure$u7d$$u7d$::h2134487fd90d5dc0 + 16
41  wezterm-gui                   	       0x105fa9170 std::rt::lang_start_internal::h3ee2927a216fad5d + 364
42  wezterm-gui                   	       0x104955470 main + 52
43  dyld                          	       0x182a68274 start + 2840

Thread 1:
0   libsystem_kernel.dylib        	       0x182daa4e8 __semwait_signal + 8
1   libsystem_c.dylib             	       0x182c896f0 nanosleep + 220
2   wezterm-gui                   	       0x105f81824 std::thread::sleep::h420527ea9fbceca9 + 84
3   wezterm-gui                   	       0x1047bb4f0 std::sys::backtrace::__rust_begin_short_backtrace::he455dc543d9196c5 + 784
4   wezterm-gui                   	       0x1047c13f8 core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h10f2e4364a5c8de3 + 172
5   wezterm-gui                   	       0x105fa6d88 std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963 + 52
6   libsystem_pthread.dylib       	       0x182de82e4 _pthread_start + 136
7   libsystem_pthread.dylib       	       0x182de30fc thread_start + 8

Thread 2:: async-io
0   libsystem_kernel.dylib        	       0x182dad01c kevent + 8
1   wezterm-gui                   	       0x105e8a9b8 rustix::backend::event::syscalls::kevent::hcb18b68fe0769c10 + 24
2   wezterm-gui                   	       0x105e863f0 polling::kqueue::Poller::wait::h3bffaa276125bdbd + 160
3   wezterm-gui                   	       0x105e87ca8 polling::Poller::wait::hc606bb6bd14cdb82 + 1156
4   wezterm-gui                   	       0x105e7c284 async_io::reactor::ReactorLock::react::h4dfe46a22fa5886e + 212
5   wezterm-gui                   	       0x105e7d6fc async_io::driver::main_loop::h0713682e53a2f7ae + 416
6   wezterm-gui                   	       0x105e83034 std::sys::backtrace::__rust_begin_short_backtrace::h4e774486c75368da + 12
7   wezterm-gui                   	       0x105e803c4 core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h3aab1321d87e849a + 168
8   wezterm-gui                   	       0x105fa6d88 std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963 + 52
9   libsystem_pthread.dylib       	       0x182de82e4 _pthread_start + 136
10  libsystem_pthread.dylib       	       0x182de30fc thread_start + 8

Thread 3:
0   libsystem_kernel.dylib        	       0x182da6ed0 semaphore_wait_trap + 8
1   libdispatch.dylib             	       0x182c35b50 _dispatch_sema4_wait + 28
2   libdispatch.dylib             	       0x182c36204 _dispatch_semaphore_wait_slow + 132
3   wezterm-gui                   	       0x105f81da0 std::thread::Thread::park::h69b29b2e7cf1d859 + 72
4   wezterm-gui                   	       0x10577a5f0 std::sync::mpmc::list::Channel$LT$T$GT$::recv::_$u7b$$u7b$closure$u7d$$u7d$::h15223933ef7682e2 + 332
5   wezterm-gui                   	       0x10577a338 std::sync::mpmc::list::Channel$LT$T$GT$::recv::h18436c43674cfc73 + 288
6   wezterm-gui                   	       0x10579e460 std::sys::backtrace::__rust_begin_short_backtrace::h959f2c73884ab6c2 + 100
7   wezterm-gui                   	       0x10577ce0c core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::hc15c0be938c97a6b + 224
8   wezterm-gui                   	       0x105fa6d88 std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963 + 52
9   libsystem_pthread.dylib       	       0x182de82e4 _pthread_start + 136
10  libsystem_pthread.dylib       	       0x182de30fc thread_start + 8

Thread 4:
0   libsystem_pthread.dylib       	       0x182de30e8 start_wqthread + 0

Thread 5:
0   libsystem_pthread.dylib       	       0x182de30e8 start_wqthread + 0

Thread 6:
0   libsystem_kernel.dylib        	       0x182daa4e8 __semwait_signal + 8
1   libsystem_c.dylib             	       0x182c896f0 nanosleep + 220
2   wezterm-gui                   	       0x105f81824 std::thread::sleep::h420527ea9fbceca9 + 84
3   wezterm-gui                   	       0x105242cd8 mux::ssh_agent::AgentProxy::process_updates::h6817902f9c9a50cb + 108
4   wezterm-gui                   	       0x10522ba88 std::sys::backtrace::__rust_begin_short_backtrace::h510d67e64091169b + 12
5   wezterm-gui                   	       0x1051f5d4c core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h49ee5541001a0e1e + 156
6   wezterm-gui                   	       0x105fa6d88 std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963 + 52
7   libsystem_pthread.dylib       	       0x182de82e4 _pthread_start + 136
8   libsystem_pthread.dylib       	       0x182de30fc thread_start + 8

Thread 7:: notify-rs fsevents loop
0   libsystem_kernel.dylib        	       0x182da6f54 mach_msg2_trap + 8
1   libsystem_kernel.dylib        	       0x182db9604 mach_msg2_internal + 80
2   libsystem_kernel.dylib        	       0x182dafaf8 mach_msg_overwrite + 480
3   libsystem_kernel.dylib        	       0x182da729c mach_msg + 24
4   CoreFoundation                	       0x182ed0a4c __CFRunLoopServiceMachPort + 160
5   CoreFoundation                	       0x182ecf2ac __CFRunLoopRun + 1212
6   CoreFoundation                	       0x182ece734 CFRunLoopRunSpecific + 588
7   CoreFoundation                	       0x182f499d0 CFRunLoopRun + 64
8   wezterm-gui                   	       0x105b40990 std::sys::backtrace::__rust_begin_short_backtrace::hc660d0bb45e32ba6 + 156
9   wezterm-gui                   	       0x105b46988 core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h371cf49e0e03387a + 184
10  wezterm-gui                   	       0x105fa6d88 std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963 + 52
11  libsystem_pthread.dylib       	       0x182de82e4 _pthread_start + 136
12  libsystem_pthread.dylib       	       0x182de30fc thread_start + 8

Thread 8:
0   libsystem_kernel.dylib        	       0x182daf804 __accept + 8
1   wezterm-gui                   	       0x105fab4d8 _$LT$std..os..unix..net..listener..Incoming$u20$as$u20$core..iter..traits..iterator..Iterator$GT$::next::h39bc8de8bd0e17a4 + 80
2   wezterm-gui                   	       0x104f21214 wezterm_mux_server_impl::local::LocalListener::run::h033ac6fb85a639d1 + 60
3   wezterm-gui                   	       0x1047bdfc8 std::sys::backtrace::__rust_begin_short_backtrace::heea4e1cbb9050922 + 308
4   wezterm-gui                   	       0x1047c2d34 core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h90f82904c2417534 + 192
5   wezterm-gui                   	       0x105fa6d88 std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963 + 52
6   libsystem_pthread.dylib       	       0x182de82e4 _pthread_start + 136
7   libsystem_pthread.dylib       	       0x182de30fc thread_start + 8

Thread 9:
0   libsystem_kernel.dylib        	       0x182da6ed0 semaphore_wait_trap + 8
1   libdispatch.dylib             	       0x182c35b50 _dispatch_sema4_wait + 28
2   libdispatch.dylib             	       0x182c36204 _dispatch_semaphore_wait_slow + 132
3   wezterm-gui                   	       0x105f81da0 std::thread::Thread::park::h69b29b2e7cf1d859 + 72
4   wezterm-gui                   	       0x105be2444 std::sync::mpmc::list::Channel$LT$T$GT$::recv::_$u7b$$u7b$closure$u7d$$u7d$::h72fe8c1a11e31eba + 236
5   wezterm-gui                   	       0x105be0204 std::sync::mpmc::Receiver$LT$T$GT$::recv::h1e58ae479652b630 + 460
6   wezterm-gui                   	       0x105bb6fc0 std::sys::backtrace::__rust_begin_short_backtrace::h7ba709cf85f6ee78 + 48
7   wezterm-gui                   	       0x105bb7b34 core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h3b7cc171e1081533 + 192
8   wezterm-gui                   	       0x105fa6d88 std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963 + 52
9   libsystem_pthread.dylib       	       0x182de82e4 _pthread_start + 136
10  libsystem_pthread.dylib       	       0x182de30fc thread_start + 8

Thread 10:
0   libsystem_kernel.dylib        	       0x182dae5a0 __wait4 + 8
1   wezterm-gui                   	       0x105fab9e4 std::process::Child::wait::hf9a6512d9cc96caa + 96
2   wezterm-gui                   	       0x105b59fdc _$LT$std..process..Child$u20$as$u20$portable_pty..Child$GT$::wait::h6bfab8b3795e935f + 28
3   wezterm-gui                   	       0x10522c464 std::sys::backtrace::__rust_begin_short_backtrace::he47b803ffe1c5469 + 44
4   wezterm-gui                   	       0x1051f5180 core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h019f6a1394c21703 + 196
5   wezterm-gui                   	       0x105fa6d88 std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963 + 52
6   libsystem_pthread.dylib       	       0x182de82e4 _pthread_start + 136
7   libsystem_pthread.dylib       	       0x182de30fc thread_start + 8

Thread 11:
0   libsystem_kernel.dylib        	       0x182da7ad0 read + 8
1   wezterm-gui                   	       0x105d15e1c filedescriptor::unix::_$LT$impl$u20$std..io..Read$u20$for$u20$filedescriptor..FileDescriptor$GT$::read::hf65738344351ab14 + 16
2   wezterm-gui                   	       0x105b4f000 _$LT$portable_pty..unix..PtyFd$u20$as$u20$std..io..Read$GT$::read::h5b295216ca2ad355 + 12
3   wezterm-gui                   	       0x1052a3124 mux::read_from_pane_pty::hae75a1d1f6491e0b + 1636
4   wezterm-gui                   	       0x10522bac0 std::sys::backtrace::__rust_begin_short_backtrace::h7e7394159799eef0 + 48
5   wezterm-gui                   	       0x1051f574c core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h1950973a8fdd5669 + 228
6   wezterm-gui                   	       0x105fa6d88 std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963 + 52
7   libsystem_pthread.dylib       	       0x182de82e4 _pthread_start + 136
8   libsystem_pthread.dylib       	       0x182de30fc thread_start + 8

Thread 12:
0   libsystem_kernel.dylib        	       0x182da7ad0 read + 8
1   wezterm-gui                   	       0x105d15e1c filedescriptor::unix::_$LT$impl$u20$std..io..Read$u20$for$u20$filedescriptor..FileDescriptor$GT$::read::hf65738344351ab14 + 16
2   wezterm-gui                   	       0x1052a2518 mux::parse_buffered_data::h56addf26b192e2b0 + 384
3   wezterm-gui                   	       0x10522c58c std::sys::backtrace::__rust_begin_short_backtrace::hecf333818d4cfa5d + 36
4   wezterm-gui                   	       0x1051f5450 core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h06245a6b6483be90 + 184
5   wezterm-gui                   	       0x105fa6d88 std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963 + 52
6   libsystem_pthread.dylib       	       0x182de82e4 _pthread_start + 136
7   libsystem_pthread.dylib       	       0x182de30fc thread_start + 8

Thread 13:
0   libsystem_pthread.dylib       	       0x182de30e8 start_wqthread + 0

Thread 14:: com.apple.NSEventThread
0   libsystem_kernel.dylib        	       0x182da6f54 mach_msg2_trap + 8
1   libsystem_kernel.dylib        	       0x182db9604 mach_msg2_internal + 80
2   libsystem_kernel.dylib        	       0x182dafaf8 mach_msg_overwrite + 480
3   libsystem_kernel.dylib        	       0x182da729c mach_msg + 24
4   CoreFoundation                	       0x182ed0a4c __CFRunLoopServiceMachPort + 160
5   CoreFoundation                	       0x182ecf2ac __CFRunLoopRun + 1212
6   CoreFoundation                	       0x182ece734 CFRunLoopRunSpecific + 588
7   AppKit                        	       0x186b6b278 _NSEventThread + 148
8   libsystem_pthread.dylib       	       0x182de82e4 _pthread_start + 136
9   libsystem_pthread.dylib       	       0x182de30fc thread_start + 8

Thread 15:: update_checker
0   libsystem_kernel.dylib        	       0x182daa4e8 __semwait_signal + 8
1   libsystem_c.dylib             	       0x182c896f0 nanosleep + 220
2   wezterm-gui                   	       0x105f81824 std::thread::sleep::h420527ea9fbceca9 + 84
3   wezterm-gui                   	       0x104949be4 wezterm_gui::update::update_checker::h1ea906e05148bede + 496
4   wezterm-gui                   	       0x1047bb1d8 std::sys::backtrace::__rust_begin_short_backtrace::he2d50a99040038e9 + 12
5   wezterm-gui                   	       0x1047c3310 core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::he1fb72cf8f6ee7e8 + 132
6   wezterm-gui                   	       0x105fa6d88 std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963 + 52
7   libsystem_pthread.dylib       	       0x182de82e4 _pthread_start + 136
8   libsystem_pthread.dylib       	       0x182de30fc thread_start + 8

Thread 16:
0   libsystem_pthread.dylib       	       0x182de30e8 start_wqthread + 0

Thread 17:: HIE: M_ 753d1f00cb85cb67 2025-04-11 00:10:13.707
0   libsystem_kernel.dylib        	       0x182da6f54 mach_msg2_trap + 8
1   libsystem_kernel.dylib        	       0x182db9604 mach_msg2_internal + 80
2   libsystem_kernel.dylib        	       0x182dd6458 thread_suspend + 108
3   HIServices                    	       0x189860164 SOME_OTHER_THREAD_SWALLOWED_AT_LEAST_ONE_EXCEPTION + 20
4   Foundation                    	       0x184099444 __NSThread__start__ + 724
5   libsystem_pthread.dylib       	       0x182de82e4 _pthread_start + 136
6   libsystem_pthread.dylib       	       0x182de30fc thread_start + 8


Thread 0 crashed with ARM Thread State (64-bit):
    x0: 0x0000000000000000   x1: 0x0000000000000000   x2: 0x0000000000000000   x3: 0x0000000000000000
    x4: 0x0000000182da2e1b   x5: 0x000000016b73a030   x6: 0x000000000000006e   x7: 0x00000000000001ab
    x8: 0xe8a2c15552698c8f   x9: 0xe8a2c154be1c04cf  x10: 0x0000000000000051  x11: 0x000000000000000b
   x12: 0x000000000000000b  x13: 0x00000001832aeca2  x14: 0x00000000001ff800  x15: 0x00000000000007fb
   x16: 0x0000000000000148  x17: 0x00000001f4d9a2c0  x18: 0x0000000000000000  x19: 0x0000000000000006
   x20: 0x0000000000000103  x21: 0x00000001ec758920  x22: 0x0000000000000028  x23: 0x00000000ffffffff
   x24: 0x000000016b73a1b0  x25: 0x0000000000000000  x26: 0x000000000000000b  x27: 0x7ffffffffffffff6
   x28: 0x00006000012385b0   fp: 0x000000016b739fa0   lr: 0x0000000182de7f70
    sp: 0x000000016b739f80   pc: 0x0000000182daf720 cpsr: 0x40000000
   far: 0x0000000000000000  esr: 0x56000080  Address size fault

Binary Images:
       0x1046b8000 -        0x107a1ffff wezterm-gui (*) <bb701806-68c6-3914-973c-2eb3efa76637> /Volumes/VOLUME/*/wezterm-gui
       0x10884c000 -        0x108857fff libiconv.2.dylib (*) <63274c92-3b27-3bcb-8d7a-5699f022eb96> /Volumes/VOLUME/*/libiconv.2.dylib
       0x108884000 -        0x108897fff libz.1.3.1.dylib (*) <b0f4a2f0-d03c-3af0-8291-e89cf2c0fa94> /Volumes/VOLUME/*/libz.1.3.1.dylib
       0x108a28000 -        0x108ad7fff libc++.1.0.dylib (*) <02e70c41-24e3-3860-84e8-92ad17d3836f> /Volumes/VOLUME/*/libc++.1.0.dylib
       0x108864000 -        0x108867fff libcharset.1.dylib (*) <63395f9b-af03-33ad-9a92-d8913146c763> /Volumes/VOLUME/*/libcharset.1.dylib
       0x1088fc000 -        0x10892bfff libc++abi.1.0.dylib (*) <36b4f5f6-e73a-3993-9cc9-e31cb65706f0> /Volumes/VOLUME/*/libc++abi.1.0.dylib
       0x10bbec000 -        0x10bbf7fff libobjc-trampolines.dylib (*) <3d687e9b-e092-3632-bc1d-74b19d492de0> /usr/lib/libobjc-trampolines.dylib
       0x10df2c000 -        0x10e693fff com.apple.AGXMetalG16X (324.6) <7f8890d8-9fe6-304f-88f0-7e7e51c71300> /System/Library/Extensions/AGXMetalG16X.bundle/Contents/MacOS/AGXMetalG16X
       0x10f994000 -        0x10f9fbfff com.apple.AppleMetalOpenGLRenderer (1.0) <a969aeaf-d20c-3296-b195-742e2b280d5e> /System/Library/Extensions/AppleMetalOpenGLRenderer.bundle/Contents/MacOS/AppleMetalOpenGLRenderer
       0x182da6000 -        0x182de0ff7 libsystem_kernel.dylib (*) <eee9d0d3-dffc-37cb-9ced-b27cd0286d8c> /usr/lib/system/libsystem_kernel.dylib
       0x182de1000 -        0x182dedfff libsystem_pthread.dylib (*) <642faf7a-874e-37e6-8aba-2b0cc09a3025> /usr/lib/system/libsystem_pthread.dylib
       0x182c7b000 -        0x182cfcffb libsystem_c.dylib (*) <92699527-645f-3d8d-aed8-1cfb0c034e15> /usr/lib/system/libsystem_c.dylib
       0x182d8b000 -        0x182da5fff libc++abi.dylib (*) <e7dba219-4e97-307d-8e80-e0d97be8517b> /usr/lib/libc++abi.dylib
       0x182a10000 -        0x182a61ca3 libobjc.A.dylib (*) <b2882096-462b-3878-be2a-410f7b1a27fd> /usr/lib/libobjc.A.dylib
       0x182c31000 -        0x182c77fff libdispatch.dylib (*) <5576e4fd-aad2-3608-8c8f-4eec421236f9> /usr/lib/system/libdispatch.dylib
       0x190781000 -        0x1907cdfff com.apple.UserNotifications (1.0) <8aee99de-d865-33cb-94e1-a3451b260a97> /System/Library/Frameworks/UserNotifications.framework/Versions/A/UserNotifications
       0x182e53000 -        0x183347fff com.apple.CoreFoundation (6.9) <190e6a36-fcaa-3ea3-94bb-7009c44653da> /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
       0x18e332000 -        0x18e639fff com.apple.HIToolbox (2.1.1) <950f1236-acaf-379d-819f-6c6b0b5deabd> /System/Library/Frameworks/Carbon.framework/Versions/A/Frameworks/HIToolbox.framework/Versions/A/HIToolbox
       0x186a0b000 -        0x187e47fff com.apple.AppKit (6.9) <b88a44c1-d617-33dc-90ed-b6ab417c428e> /System/Library/Frameworks/AppKit.framework/Versions/C/AppKit
       0x182a62000 -        0x182ae3f3f dyld (*) <398a133c-9bcb-317f-a064-a40d3cea3c0f> /usr/lib/dyld
               0x0 - 0xffffffffffffffff ??? (*) <00000000-0000-0000-0000-000000000000> ???
       0x182dee000 -        0x182e1affb libdyld.dylib (*) <c0c53058-94d2-3d9e-9e92-56ba8b43c327> /usr/lib/system/libdyld.dylib
       0x18981f000 -        0x18988bfff com.apple.HIServices (1.22) <5af090d7-4d2e-3263-9bec-687bc2058651> /System/Library/Frameworks/ApplicationServices.framework/Versions/A/Frameworks/HIServices.framework/Versions/A/HIServices
       0x184045000 -        0x184e8cfff com.apple.Foundation (6.9) <16d282d0-8b48-3e76-8036-fcb45dece518> /System/Library/Frameworks/Foundation.framework/Versions/C/Foundation

External Modification Summary:
  Calls made by other processes targeting this process:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0
  Calls made by this process:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0
  Calls made by all processes on this machine:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0

VM Region Summary:
ReadOnly portion of Libraries: Total=1.6G resident=0K(0%) swapped_out_or_unallocated=1.6G(100%)
Writable regions: Total=1.3G written=737K(0%) resident=737K(0%) swapped_out=0K(0%) unallocated=1.3G(100%)

                                VIRTUAL   REGION 
REGION TYPE                        SIZE    COUNT (non-coalesced) 
===========                     =======  ======= 
Accelerate framework               128K        1 
Activity Tracing                   256K        1 
CG image                            96K        4 
ColorSync                          624K       31 
CoreAnimation                      608K       38 
CoreGraphics                        32K        2 
CoreUI image data                 1136K        8 
Foundation                          16K        1 
Kernel Alloc Once                   32K        1 
MALLOC                             1.2G       54 
MALLOC guard page                  192K       12 
OpenGL GLSL                        256K        3 
STACK GUARD                        272K       17 
Stack                             33.5M       18 
Stack Guard                       56.0M        1 
VM_ALLOCATE                       2064K       47 
VM_ALLOCATE (reserved)            1536K       12         reserved VM address space (unallocated)
__AUTH                            5134K      657 
__AUTH_CONST                      69.3M      899 
__CTF                               824        1 
__DATA                            24.3M      889 
__DATA_CONST                      29.5M      915 
__DATA_DIRTY                      2755K      334 
__FONT_DATA                        2352        1 
__GLSLBUILTINS                    5174K        1 
__INFO_FILTER                         8        1 
__LINKEDIT                       616.8M       10 
__OBJC_RW                         2374K        1 
__TEXT                             1.0G      935 
__TPRO_CONST                       272K        2 
mapped file                      227.1M       25 
owned unmapped memory             2256K        1 
page table in kernel               737K        1 
shared memory                     1392K       15 
===========                     =======  ======= 
TOTAL                              3.3G     4939 
TOTAL, minus reserved VM space     3.3G     4939 



-----------
Full Report
-----------

{"app_name":"wezterm-gui","timestamp":"2025-04-11 00:10:14.00 -0400","app_version":"","slice_uuid":"bb701806-68c6-3914-973c-2eb3efa76637","build_version":"","platform":1,"share_with_app_devs":0,"is_first_party":1,"bug_type":"309","os_version":"macOS 15.3.2 (24D81)","roots_installed":0,"incident_id":"53B47396-8EC2-499B-BFA9-882C77EF6C0E","name":"wezterm-gui"}
{
  "uptime" : 1400000,
  "procRole" : "Foreground",
  "version" : 2,
  "userID" : 501,
  "deployVersion" : 210,
  "modelCode" : "Mac16,8",
  "coalitionID" : 117253,
  "osVersion" : {
    "train" : "macOS 15.3.2",
    "build" : "24D81",
    "releaseType" : "User"
  },
  "captureTime" : "2025-04-11 00:10:13.7248 -0400",
  "codeSigningMonitor" : 2,
  "incident" : "53B47396-8EC2-499B-BFA9-882C77EF6C0E",
  "pid" : 96589,
  "translated" : false,
  "cpuType" : "ARM-64",
  "roots_installed" : 0,
  "bug_type" : "309",
  "procLaunch" : "2025-04-11 00:10:11.3024 -0400",
  "procStartAbsTime" : 33865364346437,
  "procExitAbsTime" : 33865422060757,
  "procName" : "wezterm-gui",
  "procPath" : "\/Volumes\/VOLUME\/*\/wezterm-gui",
  "parentProc" : "launchd",
  "parentPid" : 1,
  "coalitionName" : "com.github.wez.wezterm",
  "crashReporterKey" : "5D4FA808-8CE4-A3D9-727E-87A256D2C6BA",
  "codeSigningID" : "wezterm-gui",
  "codeSigningTeamID" : "",
  "codeSigningFlags" : 570556929,
  "codeSigningValidationCategory" : 10,
  "codeSigningTrustLevel" : 4294967295,
  "instructionByteStream" : {"beforePC":"fyMD1f17v6n9AwCRcuD\/l78DAJH9e8Go\/w9f1sADX9YQKYDSARAA1A==","atPC":"AwEAVH8jA9X9e7+p\/QMAkWfg\/5e\/AwCR\/XvBqP8PX9bAA1\/WcAqA0g=="},
  "bootSessionUUID" : "2FBEA951-4D59-4753-8A69-9878BD198E25",
  "wakeTime" : 16405,
  "sleepWakeUUID" : "6CFFEC00-340D-4020-B90B-9B4FE874843E",
  "sip" : "enabled",
  "exception" : {"codes":"0x0000000000000000, 0x0000000000000000","rawCodes":[0,0],"type":"EXC_CRASH","signal":"SIGABRT"},
  "termination" : {"flags":0,"code":6,"namespace":"SIGNAL","indicator":"Abort trap: 6","byProc":"wezterm-gui","byPid":96589},
  "asi" : {"libsystem_c.dylib":["abort() called"]},
  "extMods" : {"caller":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"system":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"targeted":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"warnings":0},
  "lastExceptionBacktrace" : [{"imageOffset":982644,"symbol":"__exceptionPreprocess","symbolLocation":164,"imageIndex":16},{"imageOffset":109784,"symbol":"objc_exception_throw","symbolLocation":88,"imageIndex":13},{"imageOffset":1102232,"symbol":"-[NSCalendarDate initWithCoder:]","symbolLocation":0,"imageIndex":23},{"imageOffset":8556,"symbol":"__53+[UNUserNotificationCenter currentNotificationCenter]_block_invoke","symbolLocation":680,"imageIndex":15},{"imageOffset":17844,"symbol":"_dispatch_client_callout","symbolLocation":20,"imageIndex":14},{"imageOffset":24064,"symbol":"_dispatch_once_callout","symbolLocation":32,"imageIndex":14},{"imageOffset":7872,"symbol":"+[UNUserNotificationCenter currentNotificationCenter]","symbolLocation":156,"imageIndex":15},{"imageOffset":16708164,"symbol":"objc2_user_notifications::generated::__UNUserNotificationCenter::UNUserNotificationCenter::currentNotificationCenter::h47c721130f09efaa","symbolLocation":152,"imageIndex":0},{"imageOffset":16679436,"symbol":"std::sync::poison::once::Once::call_once::_$u7b$$u7b$closure$u7d$$u7d$::he253d293e8981808","symbolLocation":36,"imageIndex":0},{"imageOffset":26834640,"symbol":"std::sys::sync::once::queue::Once::call::h93034df32e4fd11f","symbolLocation":532,"imageIndex":0},{"imageOffset":16680596,"symbol":"std::sync::poison::once::Once::call_once::_$u7b$$u7b$closure$u7d$$u7d$::hecd3d0de0ed922ed","symbolLocation":1132,"imageIndex":0},{"imageOffset":26834640,"symbol":"std::sys::sync::once::queue::Once::call::h93034df32e4fd11f","symbolLocation":532,"imageIndex":0},{"imageOffset":16683876,"symbol":"wezterm_toast_notification::macos::show_notif::h6d114722d186ad79","symbolLocation":964,"imageIndex":0},{"imageOffset":16686644,"symbol":"wezterm_toast_notification::show::ha5e97ad270427efa","symbolLocation":24,"imageIndex":0},{"imageOffset":16687624,"symbol":"wezterm_toast_notification::persistent_toast_notification::hb15a9674d770feeb","symbolLocation":252,"imageIndex":0},{"imageOffset":3534816,"symbol":"wezterm_gui::frontend::GuiFrontEnd::try_new::_$u7b$$u7b$closure$u7d$$u7d$::ha698bb4aeec6c6d1","symbolLocation":1428,"imageIndex":0},{"imageOffset":12244008,"symbol":"hashbrown::map::HashMap$LT$K$C$V$C$S$C$A$GT$::retain::hbf1413724f5bc98c","symbolLocation":796,"imageIndex":0},{"imageOffset":12512496,"symbol":"mux::Mux::notify::h10d75e0a86613360","symbolLocation":60,"imageIndex":0},{"imageOffset":11670908,"symbol":"_$LT$mux..localpane..LocalPaneNotifHandler$u20$as$u20$wezterm_term..terminal..AlertHandler$GT$::alert::_$u7b$$u7b$closure$u7d$$u7d$::haef034b8edec96f9","symbolLocation":312,"imageIndex":0},{"imageOffset":11600848,"symbol":"async_task::raw::RawTask$LT$F$C$T$C$S$C$M$GT$::run::hb3bd718ba59de625","symbolLocation":228,"imageIndex":0},{"imageOffset":13628532,"symbol":"window::spawn::SpawnQueue::run::h42565c2d3d837e54","symbolLocation":880,"imageIndex":0},{"imageOffset":13629564,"symbol":"window::spawn::SpawnQueue::trigger::h39213bedfbce3652","symbolLocation":52,"imageIndex":0},{"imageOffset":510952,"symbol":"__CFRUNLOOP_IS_CALLING_OUT_TO_AN_OBSERVER_CALLBACK_FUNCTION__","symbolLocation":36,"imageIndex":16},{"imageOffset":510676,"symbol":"__CFRunLoopDoObservers","symbolLocation":552,"imageIndex":16},{"imageOffset":508992,"symbol":"__CFRunLoopRun","symbolLocation":1616,"imageIndex":16},{"imageOffset":505652,"symbol":"CFRunLoopRunSpecific","symbolLocation":588,"imageIndex":16},{"imageOffset":1094960,"symbol":"RunCurrentEventLoopInMode","symbolLocation":292,"imageIndex":17},{"imageOffset":1119048,"symbol":"ReceiveNextEventCommon","symbolLocation":676,"imageIndex":17},{"imageOffset":1119496,"symbol":"_BlockUntilNextEventMatchingListInModeWithFilter","symbolLocation":76,"imageIndex":17},{"imageOffset":243784,"symbol":"_DPSNextEvent","symbolLocation":660,"imageIndex":18},{"imageOffset":10099748,"symbol":"-[NSApplication(NSEventRouting) _nextEventMatchingEventMask:untilDate:inMode:dequeue:]","symbolLocation":688,"imageIndex":18},{"imageOffset":190580,"symbol":"-[NSApplication run]","symbolLocation":480,"imageIndex":18},{"imageOffset":13703668,"symbol":"_$LT$window..os..macos..connection..Connection$u20$as$u20$window..connection..ConnectionOps$GT$::run_message_loop::hf731ce822874a5e4","symbolLocation":24,"imageIndex":0},{"imageOffset":2708996,"symbol":"wezterm_gui::run_terminal_gui::h4798b2a6b3a37eec","symbolLocation":2760,"imageIndex":0},{"imageOffset":2716536,"symbol":"wezterm_gui::main::h40b3e5a05425062e","symbolLocation":4688,"imageIndex":0},{"imageOffset":1061316,"symbol":"std::sys::backtrace::__rust_begin_short_backtrace::hdf1788d78bcb9aa4","symbolLocation":12,"imageIndex":0},{"imageOffset":1926884,"symbol":"std::rt::lang_start::_$u7b$$u7b$closure$u7d$$u7d$::h2134487fd90d5dc0","symbolLocation":16,"imageIndex":0},{"imageOffset":26153328,"symbol":"std::rt::lang_start_internal::h3ee2927a216fad5d","symbolLocation":364,"imageIndex":0},{"imageOffset":2741360,"symbol":"main","symbolLocation":52,"imageIndex":0},{"imageOffset":25204,"symbol":"start","symbolLocation":2840,"imageIndex":19}],
  "faultingThread" : 0,
  "threads" : [{"threadState":{"x":[{"value":0},{"value":0},{"value":0},{"value":0},{"value":6490304027},{"value":6097707056},{"value":110},{"value":427},{"value":16763173335225437327},{"value":16763173332737328335},{"value":81},{"value":11},{"value":11},{"value":6495595682},{"value":2095104},{"value":2043},{"value":328},{"value":8402870976},{"value":0},{"value":6},{"value":259},{"value":8262093088,"symbolLocation":224,"symbol":"_main_thread"},{"value":40},{"value":4294967295},{"value":6097707440},{"value":0},{"value":11},{"value":9223372036854775798},{"value":105553135371696}],"flavor":"ARM_THREAD_STATE64","lr":{"value":6490586992},"cpsr":{"value":1073741824},"fp":{"value":6097706912},"sp":{"value":6097706880},"esr":{"value":1442840704,"description":" Address size fault"},"pc":{"value":6490355488,"matchesCrashFrame":1},"far":{"value":0}},"id":62863730,"triggered":true,"name":"main","queue":"com.apple.main-thread","frames":[{"imageOffset":38688,"symbol":"__pthread_kill","symbolLocation":8,"imageIndex":9},{"imageOffset":28528,"symbol":"pthread_kill","symbolLocation":288,"imageIndex":10},{"imageOffset":497928,"symbol":"abort","symbolLocation":128,"imageIndex":11},{"imageOffset":78924,"symbol":"abort_message","symbolLocation":132,"imageIndex":12},{"imageOffset":6720,"symbol":"demangling_terminate_handler()","symbolLocation":348,"imageIndex":12},{"imageOffset":152548,"symbol":"_objc_terminate()","symbolLocation":156,"imageIndex":13},{"imageOffset":75536,"symbol":"std::__terminate(void (*)())","symbolLocation":16,"imageIndex":12},{"imageOffset":75444,"symbol":"std::terminate()","symbolLocation":108,"imageIndex":12},{"imageOffset":17864,"symbol":"_dispatch_client_callout","symbolLocation":40,"imageIndex":14},{"imageOffset":24064,"symbol":"_dispatch_once_callout","symbolLocation":32,"imageIndex":14},{"imageOffset":7872,"symbol":"+[UNUserNotificationCenter currentNotificationCenter]","symbolLocation":156,"imageIndex":15},{"imageOffset":16708164,"symbol":"objc2_user_notifications::generated::__UNUserNotificationCenter::UNUserNotificationCenter::currentNotificationCenter::h47c721130f09efaa","symbolLocation":152,"imageIndex":0},{"imageOffset":16679436,"symbol":"std::sync::poison::once::Once::call_once::_$u7b$$u7b$closure$u7d$$u7d$::he253d293e8981808","symbolLocation":36,"imageIndex":0},{"imageOffset":26834640,"symbol":"std::sys::sync::once::queue::Once::call::h93034df32e4fd11f","symbolLocation":532,"imageIndex":0},{"imageOffset":16680596,"symbol":"std::sync::poison::once::Once::call_once::_$u7b$$u7b$closure$u7d$$u7d$::hecd3d0de0ed922ed","symbolLocation":1132,"imageIndex":0},{"imageOffset":26834640,"symbol":"std::sys::sync::once::queue::Once::call::h93034df32e4fd11f","symbolLocation":532,"imageIndex":0},{"imageOffset":16683876,"symbol":"wezterm_toast_notification::macos::show_notif::h6d114722d186ad79","symbolLocation":964,"imageIndex":0},{"imageOffset":16686644,"symbol":"wezterm_toast_notification::show::ha5e97ad270427efa","symbolLocation":24,"imageIndex":0},{"imageOffset":16687624,"symbol":"wezterm_toast_notification::persistent_toast_notification::hb15a9674d770feeb","symbolLocation":252,"imageIndex":0},{"imageOffset":3534816,"symbol":"wezterm_gui::frontend::GuiFrontEnd::try_new::_$u7b$$u7b$closure$u7d$$u7d$::ha698bb4aeec6c6d1","symbolLocation":1428,"imageIndex":0},{"imageOffset":12244008,"symbol":"hashbrown::map::HashMap$LT$K$C$V$C$S$C$A$GT$::retain::hbf1413724f5bc98c","symbolLocation":796,"imageIndex":0},{"imageOffset":12512496,"symbol":"mux::Mux::notify::h10d75e0a86613360","symbolLocation":60,"imageIndex":0},{"imageOffset":11670908,"symbol":"_$LT$mux..localpane..LocalPaneNotifHandler$u20$as$u20$wezterm_term..terminal..AlertHandler$GT$::alert::_$u7b$$u7b$closure$u7d$$u7d$::haef034b8edec96f9","symbolLocation":312,"imageIndex":0},{"imageOffset":11600848,"symbol":"async_task::raw::RawTask$LT$F$C$T$C$S$C$M$GT$::run::hb3bd718ba59de625","symbolLocation":228,"imageIndex":0},{"imageOffset":13628532,"symbol":"window::spawn::SpawnQueue::run::h42565c2d3d837e54","symbolLocation":880,"imageIndex":0},{"imageOffset":13629564,"symbol":"window::spawn::SpawnQueue::trigger::h39213bedfbce3652","symbolLocation":52,"imageIndex":0},{"imageOffset":510952,"symbol":"__CFRUNLOOP_IS_CALLING_OUT_TO_AN_OBSERVER_CALLBACK_FUNCTION__","symbolLocation":36,"imageIndex":16},{"imageOffset":510676,"symbol":"__CFRunLoopDoObservers","symbolLocation":552,"imageIndex":16},{"imageOffset":508992,"symbol":"__CFRunLoopRun","symbolLocation":1616,"imageIndex":16},{"imageOffset":505652,"symbol":"CFRunLoopRunSpecific","symbolLocation":588,"imageIndex":16},{"imageOffset":1094960,"symbol":"RunCurrentEventLoopInMode","symbolLocation":292,"imageIndex":17},{"imageOffset":1119048,"symbol":"ReceiveNextEventCommon","symbolLocation":676,"imageIndex":17},{"imageOffset":1119496,"symbol":"_BlockUntilNextEventMatchingListInModeWithFilter","symbolLocation":76,"imageIndex":17},{"imageOffset":243784,"symbol":"_DPSNextEvent","symbolLocation":660,"imageIndex":18},{"imageOffset":10099748,"symbol":"-[NSApplication(NSEventRouting) _nextEventMatchingEventMask:untilDate:inMode:dequeue:]","symbolLocation":688,"imageIndex":18},{"imageOffset":190580,"symbol":"-[NSApplication run]","symbolLocation":480,"imageIndex":18},{"imageOffset":13703668,"symbol":"_$LT$window..os..macos..connection..Connection$u20$as$u20$window..connection..ConnectionOps$GT$::run_message_loop::hf731ce822874a5e4","symbolLocation":24,"imageIndex":0},{"imageOffset":2708996,"symbol":"wezterm_gui::run_terminal_gui::h4798b2a6b3a37eec","symbolLocation":2760,"imageIndex":0},{"imageOffset":2716536,"symbol":"wezterm_gui::main::h40b3e5a05425062e","symbolLocation":4688,"imageIndex":0},{"imageOffset":1061316,"symbol":"std::sys::backtrace::__rust_begin_short_backtrace::hdf1788d78bcb9aa4","symbolLocation":12,"imageIndex":0},{"imageOffset":1926884,"symbol":"std::rt::lang_start::_$u7b$$u7b$closure$u7d$$u7d$::h2134487fd90d5dc0","symbolLocation":16,"imageIndex":0},{"imageOffset":26153328,"symbol":"std::rt::lang_start_internal::h3ee2927a216fad5d","symbolLocation":364,"imageIndex":0},{"imageOffset":2741360,"symbol":"main","symbolLocation":52,"imageIndex":0},{"imageOffset":25204,"symbol":"start","symbolLocation":2840,"imageIndex":19}]},{"id":62863740,"frames":[{"imageOffset":17640,"symbol":"__semwait_signal","symbolLocation":8,"imageIndex":9},{"imageOffset":59120,"symbol":"nanosleep","symbolLocation":220,"imageIndex":11},{"imageOffset":25991204,"symbol":"std::thread::sleep::h420527ea9fbceca9","symbolLocation":84,"imageIndex":0},{"imageOffset":1062128,"symbol":"std::sys::backtrace::__rust_begin_short_backtrace::he455dc543d9196c5","symbolLocation":784,"imageIndex":0},{"imageOffset":1086456,"symbol":"core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h10f2e4364a5c8de3","symbolLocation":172,"imageIndex":0},{"imageOffset":26144136,"symbol":"std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963","symbolLocation":52,"imageIndex":0},{"imageOffset":29412,"symbol":"_pthread_start","symbolLocation":136,"imageIndex":10},{"imageOffset":8444,"symbol":"thread_start","symbolLocation":8,"imageIndex":10}],"threadState":{"x":[{"value":4},{"value":0},{"value":1},{"value":1},{"value":1},{"value":0},{"value":52},{"value":0},{"value":8262130464,"symbolLocation":0,"symbol":"clock_sem"},{"value":16387},{"value":17},{"value":2},{"value":0},{"value":0},{"value":4294966282},{"value":2043},{"value":334},{"value":8402871024},{"value":0},{"value":6099888808},{"value":6099888808},{"value":105553135370320},{"value":53},{"value":1},{"value":4429238898,"symbolLocation":0,"symbol":"__rust_no_alloc_shim_is_unstable"},{"value":53},{"value":4429238898,"symbolLocation":0,"symbol":"__rust_no_alloc_shim_is_unstable"},{"value":0},{"value":0}],"flavor":"ARM_THREAD_STATE64","lr":{"value":6489151216},"cpsr":{"value":1610612736},"fp":{"value":6099888784},"sp":{"value":6099888736},"esr":{"value":1442840704,"description":" Address size fault"},"pc":{"value":6490334440},"far":{"value":0}}},{"id":62863741,"name":"async-io","threadState":{"x":[{"value":0},{"value":0},{"value":0},{"value":5192583168},{"value":1024},{"value":6102033728},{"value":0},{"value":0},{"value":0},{"value":6102033728},{"value":15983999},{"value":1000000000},{"value":235096250},{"value":251080249},{"value":18446744073708140557},{"value":2147485184},{"value":363},{"value":8402872016},{"value":0},{"value":4429244432,"symbolLocation":528,"symbol":"async_io::reactor::Reactor::get::REACTOR::h3caea30f728384eb"},{"value":4429244592,"symbolLocation":688,"symbol":"async_io::reactor::Reactor::get::REACTOR::h3caea30f728384eb"},{"value":4429244592,"symbolLocation":688,"symbol":"async_io::reactor::Reactor::get::REACTOR::h3caea30f728384eb"},{"value":4429202440,"symbolLocation":0,"symbol":"tracing_core::metadata::MAX_LEVEL::hf0e4b9cfdb3bbf69"},{"value":0},{"value":4429244432,"symbolLocation":528,"symbol":"async_io::reactor::Reactor::get::REACTOR::h3caea30f728384eb"},{"value":1411059},{"value":251080249},{"value":1000000000},{"value":6102034952}],"flavor":"ARM_THREAD_STATE64","lr":{"value":4394101176},"cpsr":{"value":0},"fp":{"value":6102033632},"sp":{"value":6102033632},"esr":{"value":1442840704,"description":" Address size fault"},"pc":{"value":6490345500},"far":{"value":0}},"frames":[{"imageOffset":28700,"symbol":"kevent","symbolLocation":8,"imageIndex":9},{"imageOffset":24979896,"symbol":"rustix::backend::event::syscalls::kevent::hcb18b68fe0769c10","symbolLocation":24,"imageIndex":0},{"imageOffset":24962032,"symbol":"polling::kqueue::Poller::wait::h3bffaa276125bdbd","symbolLocation":160,"imageIndex":0},{"imageOffset":24968360,"symbol":"polling::Poller::wait::hc606bb6bd14cdb82","symbolLocation":1156,"imageIndex":0},{"imageOffset":24920708,"symbol":"async_io::reactor::ReactorLock::react::h4dfe46a22fa5886e","symbolLocation":212,"imageIndex":0},{"imageOffset":24925948,"symbol":"async_io::driver::main_loop::h0713682e53a2f7ae","symbolLocation":416,"imageIndex":0},{"imageOffset":24948788,"symbol":"std::sys::backtrace::__rust_begin_short_backtrace::h4e774486c75368da","symbolLocation":12,"imageIndex":0},{"imageOffset":24937412,"symbol":"core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h3aab1321d87e849a","symbolLocation":168,"imageIndex":0},{"imageOffset":26144136,"symbol":"std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963","symbolLocation":52,"imageIndex":0},{"imageOffset":29412,"symbol":"_pthread_start","symbolLocation":136,"imageIndex":10},{"imageOffset":8444,"symbol":"thread_start","symbolLocation":8,"imageIndex":10}]},{"id":62863742,"frames":[{"imageOffset":3792,"symbol":"semaphore_wait_trap","symbolLocation":8,"imageIndex":9},{"imageOffset":19280,"symbol":"_dispatch_sema4_wait","symbolLocation":28,"imageIndex":14},{"imageOffset":20996,"symbol":"_dispatch_semaphore_wait_slow","symbolLocation":132,"imageIndex":14},{"imageOffset":25992608,"symbol":"std::thread::Thread::park::h69b29b2e7cf1d859","symbolLocation":72,"imageIndex":0},{"imageOffset":17573360,"symbol":"std::sync::mpmc::list::Channel$LT$T$GT$::recv::_$u7b$$u7b$closure$u7d$$u7d$::h15223933ef7682e2","symbolLocation":332,"imageIndex":0},{"imageOffset":17572664,"symbol":"std::sync::mpmc::list::Channel$LT$T$GT$::recv::h18436c43674cfc73","symbolLocation":288,"imageIndex":0},{"imageOffset":17720416,"symbol":"std::sys::backtrace::__rust_begin_short_backtrace::h959f2c73884ab6c2","symbolLocation":100,"imageIndex":0},{"imageOffset":17583628,"symbol":"core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::hc15c0be938c97a6b","symbolLocation":224,"imageIndex":0},{"imageOffset":26144136,"symbol":"std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963","symbolLocation":52,"imageIndex":0},{"imageOffset":29412,"symbol":"_pthread_start","symbolLocation":136,"imageIndex":10},{"imageOffset":8444,"symbol":"thread_start","symbolLocation":8,"imageIndex":10}],"threadState":{"x":[{"value":14},{"value":8589934595},{"value":171798697235},{"value":29699698852355},{"value":14680198217728},{"value":29699698851840},{"value":48},{"value":0},{"value":0},{"value":1},{"value":40},{"value":2},{"value":96},{"value":105553135307472},{"value":2095104},{"value":2043},{"value":18446744073709551580},{"value":8402872992},{"value":0},{"value":105553169940240},{"value":105553169940176},{"value":18446744073709551615},{"value":5167418368},{"value":4429253648,"symbolLocation":0,"symbol":"std::panicking::panic_count::GLOBAL_PANIC_COUNT::h988284896f6ae7f4"},{"value":6104181760},{"value":105553121690240},{"value":0},{"value":18446744073709551615},{"value":105553121690240}],"flavor":"ARM_THREAD_STATE64","lr":{"value":6488808272},"cpsr":{"value":1610612736},"fp":{"value":6104181520},"sp":{"value":6104181504},"esr":{"value":1442840704,"description":" Address size fault"},"pc":{"value":6490320592},"far":{"value":0}}},{"id":62863743,"frames":[{"imageOffset":8424,"symbol":"start_wqthread","symbolLocation":0,"imageIndex":10}],"threadState":{"x":[{"value":6104756224},{"value":4867},{"value":6104219648},{"value":0},{"value":409604},{"value":18446744073709551615},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0}],"flavor":"ARM_THREAD_STATE64","lr":{"value":0},"cpsr":{"value":0},"fp":{"value":0},"sp":{"value":6104756224},"esr":{"value":1442840704,"description":" Address size fault"},"pc":{"value":6490566888},"far":{"value":0}}},{"id":62863746,"frames":[{"imageOffset":8424,"symbol":"start_wqthread","symbolLocation":0,"imageIndex":10}],"threadState":{"x":[{"value":6107475968},{"value":16135},{"value":6106939392},{"value":0},{"value":409604},{"value":18446744073709551615},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0},{"value":0}],"flavor":"ARM_THREAD_STATE64","lr":{"value":0},"cpsr":{"value":0},"fp":{"value":0},"sp":{"value":6107475968},"esr":{"value":1442840704,"description":" Address size fault"},"pc":{"value":6490566888},"far":{"value":0}}},{"id":62863749,"frames":[{"imageOffset":17640,"symbol":"__semwait_signal","symbolLocation":8,"imageIndex":9},{"imageOffset":59120,"symbol":"nanosleep","symbolLocation":220,"imageIndex":11},{"imageOffset":25991204,"symbol":"std::thread::sleep::h420527ea9fbceca9","symbolLocation":84,"imageIndex":0},{"imageOffset":12102872,"symbol":"mux::ssh_agent::AgentProxy::process_updates::h6817902f9c9a50cb","symbolLocation":108,"imageIndex":0},{"imageOffset":12008072,"symbol":"std::sys::backtrace::__rust_begin_short_backtrace::h510d67e64091169b","symbolLocation":12,"imageIndex":0},{"imageOffset":11787596,"symbol":"core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h49ee5541001a0e1e","symbolLocation":156,"imageIndex":0},{"imageOffset":26144136,"symbol":"std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963","symbolLocation":52,"imageIndex":0},{"imageOffset":29412,"symbol":"_pthread_start","symbolLocation":136,"imageIndex":10},{"imageOffset":8444,"symbol":"thread_start","symbolLocation":8,"imageIndex":10}],"threadState":{"x":[{"value":4},{"value":0},{"value":1},{"value":1},{"value":0},{"value":100000000},{"value":52},{"value":0},{"value":8262130464,"symbolLocation":0,"symbol":"clock_sem"},{"value":16387},{"value":17},{"value":12},{"value":13},{"value":16},{"value":4566548480},{"value":150994949},{"value":334},{"value":8402871024},{"value":0},{"value":6109621272},{"value":6109621272},{"value":4429243864,"symbolLocation":0,"symbol":"log::MAX_LOG_LEVEL_FILTER::hf2affd577e8b93db"},{"value":1},{"value":18446744073709551615},{"value":5167443344},{"value":4566571824},{"value":105553178313712},{"value":4429240688,"symbolLocation":0,"symbol":"_$LT$mux..MUX$u20$as$u20$core..ops..deref..Deref$GT$::deref::__stability::LAZY::ha91cf88105882924"},{"value":5167443400}],"flavor":"ARM_THREAD_STATE64","lr":{"value":6489151216},"cpsr":{"value":1610612736},"fp":{"value":6109621248},"sp":{"value":6109621200},"esr":{"value":1442840704,"description":" Address size fault"},"pc":{"value":6490334440},"far":{"value":0}}},{"id":62863754,"name":"notify-rs fsevents loop","threadState":{"x":[{"value":268451845},{"value":21592279046},{"value":8589934592},{"value":39646843109376},{"value":0},{"value":39646843109376},{"value":2},{"value":4294967295},{"value":18446744073709550527},{"value":2},{"value":0},{"value":0},{"value":0},{"value":9231},{"value":2095104},{"value":2043},{"value":18446744073709551569},{"value":8402874048},{"value":0},{"value":4294967295},{"value":2},{"value":39646843109376},{"value":0},{"value":39646843109376},{"value":6106898200},{"value":8589934592},{"value":21592279046},{"value":21592279046},{"value":4412409862,"symbolLocation":10080378,"symbol":"anon.ce7ee80e9e026d2aee272b26c75a308b.222"}],"flavor":"ARM_THREAD_STATE64","lr":{"value":6490396164},"cpsr":{"value":0},"fp":{"value":6106898048},"sp":{"value":6106897968},"esr":{"value":1442840704,"description":" Address size fault"},"pc":{"value":6490320724},"far":{"value":0}},"frames":[{"imageOffset":3924,"symbol":"mach_msg2_trap","symbolLocation":8,"imageIndex":9},{"imageOffset":79364,"symbol":"mach_msg2_internal","symbolLocation":80,"imageIndex":9},{"imageOffset":39672,"symbol":"mach_msg_overwrite","symbolLocation":480,"imageIndex":9},{"imageOffset":4764,"symbol":"mach_msg","symbolLocation":24,"imageIndex":9},{"imageOffset":514636,"symbol":"__CFRunLoopServiceMachPort","symbolLocation":160,"imageIndex":16},{"imageOffset":508588,"symbol":"__CFRunLoopRun","symbolLocation":1212,"imageIndex":16},{"imageOffset":505652,"symbol":"CFRunLoopRunSpecific","symbolLocation":588,"imageIndex":16},{"imageOffset":1010128,"symbol":"CFRunLoopRun","symbolLocation":64,"imageIndex":16},{"imageOffset":21531024,"symbol":"std::sys::backtrace::__rust_begin_short_backtrace::hc660d0bb45e32ba6","symbolLocation":156,"imageIndex":0},{"imageOffset":21555592,"symbol":"core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h371cf49e0e03387a","symbolLocation":184,"imageIndex":0},{"imageOffset":26144136,"symbol":"std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963","symbolLocation":52,"imageIndex":0},{"imageOffset":29412,"symbol":"_pthread_start","symbolLocation":136,"imageIndex":10},{"imageOffset":8444,"symbol":"thread_start","symbolLocation":8,"imageIndex":10}]},{"id":62863758,"frames":[{"imageOffset":38916,"symbol":"__accept","symbolLocation":8,"imageIndex":9},{"imageOffset":26162392,"symbol":"_$LT$std..os..unix..net..listener..Incoming$u20$as$u20$core..iter..traits..iterator..Iterator$GT$::next::h39bc8de8bd0e17a4","symbolLocation":80,"imageIndex":0},{"imageOffset":8819220,"symbol":"wezterm_mux_server_impl::local::LocalListener::run::h033ac6fb85a639d1","symbolLocation":60,"imageIndex":0},{"imageOffset":1073096,"symbol":"std::sys::backtrace::__rust_begin_short_backtrace::heea4e1cbb9050922","symbolLocation":308,"imageIndex":0},{"imageOffset":1092916,"symbol":"core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h90f82904c2417534","symbolLocation":192,"imageIndex":0},{"imageOffset":26144136,"symbol":"std::sys::pal::unix::thread::Thread::new::thread_start::h6b1367e7937d4963","symbolLocation":52,"imageIndex":0},{"imageOffset":29412,"symbol":"_pthread_start","symbolLocation":136,"imageIndex":10},
...
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/5r0zii3rap2dyfyip31pdf9f0hpvv3d7-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@SuperSandro2000 @mimame
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/397866
