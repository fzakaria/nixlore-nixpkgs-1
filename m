From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to deal with license compliance?
Date: Mon, 02 Feb 2026 19:17:33 +0000
Message-ID: <342570.c3837140326@nixpkgs.nixlore.dev>
In-Reply-To: <342570@nixpkgs.nixlore.dev>
References: <342570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342570#issuecomment-3837140326
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Correct me if I am wrong, but appimages still require patching. Which is by **far** illegal in this instance.

Quick download, then `appimage-run`, and indeed, duckstation just crashed at game start.

Details
```
Wayland with KDE detected, not applying Wayland workarounds.
*************** Unhandled SIGSEGV at 0x7f32314a1424 ***************
  0x0055e62d354d08 LogCallstack [../build/../src/common/crash_handler.cpp:389]
  0x0055e62d354bc8 CrashSignalHandler [../build/../src/common/crash_handler.cpp:423]
  0x007f323144278f
  0x007f32314a1424
  0x007f30e8abbe39
  0x007f30e8a9eca1
  0x007f30dc7122f5
  0x007f30dc712607
  0x007f30dc68e524
  0x007f30dc643200
  0x007f30f855c809
  0x007f30f83237a3
  0x007f30f832f64b
  0x0055e62d4aa546 LockedCreateVulkanInstance [../build/../src/util/vulkan_loader.cpp:0]
  0x0055e62d4acf25 GetAdapterList [../build/../src/util/vulkan_loader.cpp:850]
  0x0055e62d404418 GetAdapterListForAPI [../build/../src/util/gpu_device.cpp:390]
  0x0055e62cfc0e9c operator() [../build/../src/duckstation-qt/graphicssettingswidget.cpp:655]
  0x0055e62cfc0e9c __invoke_impl<(lambda at ../src/duckstation-qt/graphicssettingswidget.cpp:663:14), (lambda at ../src/duckstation-qt/graphicssettingswidget.cpp:652:31) &> [/usr/lib/gcc/x86_64-linux-gnu/12/../../../../include/c++/12/bits/invoke.h:61]
  0x0055e62cfc0e9c __invoke_r<std::function<void ()>, (lambda at ../src/duckstation-qt/graphicssettingswidget.cpp:652:31) &> [/usr/lib/gcc/x86_64-linux-gnu/12/../../../../include/c++/12/bits/invoke.h:114]
  0x0055e62cfc0e9c _M_invoke [/usr/lib/gcc/x86_64-linux-gnu/12/../../../../include/c++/12/bits/std_function.h:290]
  0x0055e62d050c14 operator() [/usr/lib/gcc/x86_64-linux-gnu/12/../../../../include/c++/12/bits/std_function.h:591]
  0x0055e62d050c14 operator() [../build/../src/duckstation-qt/qthost.cpp:1717]
  0x0055e62d050c14 __invoke_impl<void, (lambda at ../src/duckstation-qt/qthost.cpp:1716:24) &> [/usr/lib/gcc/x86_64-linux-gnu/12/../../../../include/c++/12/bits/invoke.h:61]
  0x0055e62d050c14 __invoke_r<void, (lambda at ../src/duckstation-qt/qthost.cpp:1716:24) &> [/usr/lib/gcc/x86_64-linux-gnu/12/../../../../include/c++/12/bits/invoke.h:111]
  0x0055e62d050c14 _M_invoke [/usr/lib/gcc/x86_64-linux-gnu/12/../../../../include/c++/12/bits/std_function.h:290]
  0x0055e62d373b38 operator() [/usr/lib/gcc/x86_64-linux-gnu/12/../../../../include/c++/12/bits/std_function.h:591]
  0x0055e62d373b38 ExecuteOneTask [../build/../src/common/task_queue.cpp:76]
  0x0055e62d3738c8 WorkerThreadEntryPoint [../build/../src/common/task_queue.cpp:96]
  0x007f32318f2fa3
  0x007f323149dd52
  0x007f32315255fb
  0xffffffffffffffff
*******************************************************************
Aborting application.
```
