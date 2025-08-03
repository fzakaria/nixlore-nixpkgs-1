From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer 2.8: segfault on startup
Date: Sun, 03 Aug 2025 23:16:08 +0000
Message-ID: <347719.c3148765809@nixpkgs.nixlore.dev>
In-Reply-To: <347719@nixpkgs.nixlore.dev>
References: <347719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347719#issuecomment-3148765809
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar segfault, only when I switch to the "Physical Printer" tab:
```
(lldb) bt
* thread #1, name = 'slic3r_main', stop reason = signal SIGSEGV: address not mapped to object (fault address: 0x0)
  * frame #0: 0x00007f053750c94f libwebkit2gtk-4.1.so.0`webkitWebViewBaseEnterAcceleratedCompositingMode(_WebKitWebViewBase*, WebKit::LayerTreeContext const&) + 15
    frame #1: 0x00007f05374058a7 libwebkit2gtk-4.1.so.0`WebKit::WebPageProxy::enterAcceleratedCompositingMode(WebKit::LayerTreeContext const&) + 55
    frame #2: 0x00007f053753d63e libwebkit2gtk-4.1.so.0`WebKit::DrawingAreaProxyCoordinatedGraphics::enterAcceleratedCompositingMode(unsigned long, WebKit::LayerTreeContext const&) + 94
    frame #3: 0x00007f0536e45e35 libwebkit2gtk-4.1.so.0`WebKit::DrawingAreaProxy::didReceiveMessage(IPC::Connection&, IPC::Decoder&) + 245
    frame #4: 0x00007f05373255b8 libwebkit2gtk-4.1.so.0`IPC::MessageReceiverMap::dispatchMessage(IPC::Connection&, IPC::Decoder&) + 264
    frame #5: 0x00007f053745eaac libwebkit2gtk-4.1.so.0`WebKit::WebProcessProxy::dispatchMessage(IPC::Connection&, IPC::Decoder&) + 28
    frame #6: 0x00007f0536e84d63 libwebkit2gtk-4.1.so.0`WebKit::WebProcessProxy::didReceiveMessage(IPC::Connection&, IPC::Decoder&) + 819
    frame #7: 0x00007f053731d3e2 libwebkit2gtk-4.1.so.0`IPC::Connection::dispatchMessage(WTF::UniqueRef<IPC::Decoder>) + 242
    frame #8: 0x00007f053731d8d0 libwebkit2gtk-4.1.so.0`IPC::Connection::dispatchIncomingMessages() + 752
    frame #9: 0x00007f0535ea6bb9 libjavascriptcoregtk-4.1.so.0`WTF::RunLoop::performWork() + 617
    frame #10: 0x00007f0535f602f9 libjavascriptcoregtk-4.1.so.0`WTF::RunLoop::RunLoop()::$_0::__invoke(void*) + 9
    frame #11: 0x00007f0535f5f51d libjavascriptcoregtk-4.1.so.0`WTF::RunLoop::$_0::__invoke(_GSource*, int (*)(void*), void*) + 77
    frame #12: 0x00007f053c103f6d libglib-2.0.so.0`g_main_context_dispatch_unlocked + 461
    frame #13: 0x00007f053c1062b8 libglib-2.0.so.0`g_main_context_iterate_unlocked.isra.0 + 744
    frame #14: 0x00007f053c106da7 libglib-2.0.so.0`g_main_loop_run + 119
    frame #15: 0x00007f053ca69df5 libgtk-3.so.0`gtk_main + 133
    frame #16: 0x00007f053dda3515 libwx_gtk3u_core-3.2.so.0`wxGUIEventLoop::DoRun() + 37
    frame #17: 0x00007f053e4f16f6 libwx_baseu-3.2.so.0`wxEventLoopBase::Run() + 54
    frame #18: 0x00007f053e4b5f4e libwx_baseu-3.2.so.0`wxAppConsoleBase::MainLoop() + 126
    frame #19: 0x00007f053e53e1e8 libwx_baseu-3.2.so.0`wxEntry(int&, wchar_t**) + 72
    frame #20: 0x0000561a2a61cd87 .prusa-slicer-wrapped`Slic3r::GUI::GUI_Run(Slic3r::GUI::GUI_InitParams&) + 215
    frame #21: 0x0000561a29a4edfa .prusa-slicer-wrapped`Slic3r::CLI::run(int, char**) + 810
    frame #22: 0x00007f053422a4d8 libc.so.6`__libc_start_call_main + 120
    frame #23: 0x00007f053422a59b libc.so.6`__libc_start_main@@GLIBC_2.34 + 139
    frame #24: 0x0000561a299e8ac5 .prusa-slicer-wrapped`_start + 37

```
I just switched from release-25.05 to master, same issue.
