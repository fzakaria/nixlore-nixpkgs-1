From: "mandrav" <mandrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orca slicer not working
Date: Tue, 22 Oct 2024 16:26:01 +0000
Message-ID: <345590.c2429732956@nixpkgs.nixlore.dev>
In-Reply-To: <345590@nixpkgs.nixlore.dev>
References: <345590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345590#issuecomment-2429732956
X-GitHub-Login: mandrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I 'm running into the same problem.

I 've done some investigation and it has to do with webkit. Here's the relevant stack trace:

```
Stack trace of thread 10855:
#0  0x00007f09ecd42a72 _Z48webkitWebViewBaseEnterAcceleratedCompositingModeP18_WebKitWebViewBaseRKN6WebKit16LayerTreeContextE (libwebkit2gtk-4.0.so.37 + 0xd42a72)
#1  0x00007f09ecbfe6a5 _ZN6WebKit12WebPageProxy31enterAcceleratedCompositingModeERKNS_16LayerTreeContextE (libwebkit2gtk-4.0.so.37 + 0xbfe6a5)
#2  0x00007f09ecd77cde _ZN6WebKit35DrawingAreaProxyCoordinatedGraphics31enterAcceleratedCompositingModeEmRKNS_16LayerTreeContextE (libwebkit2gtk-4.0.so.37 + 0xd77cde)
#3  0x00007f09ec8363b8 _ZN6WebKit16DrawingAreaProxy17didReceiveMessageERN3IPC10ConnectionERNS1_7DecoderE (libwebkit2gtk-4.0.so.37 + 0x8363b8)
#4  0x00007f09ecb5ecfa _ZN3IPC18MessageReceiverMap15dispatchMessageERNS_10ConnectionERNS_7DecoderE (libwebkit2gtk-4.0.so.37 + 0xb5ecfa)
#5  0x00007f09ecc8bd3d _ZThn32_N6WebKit15WebProcessProxy17didReceiveMessageERN3IPC10ConnectionERNS1_7DecoderE (libwebkit2gtk-4.0.so.37 + 0xc8bd3d)
#6  0x00007f09ecb5a335 _ZN3IPC10Connection15dispatchMessageEN3WTF9UniqueRefINS_7DecoderEEE (libwebkit2gtk-4.0.so.37 + 0xb5a335)
#7  0x00007f09ecb5ad67 _ZN3IPC10Connection24dispatchIncomingMessagesEv (libwebkit2gtk-4.0.so.37 + 0xb5ad67)
#8  0x00007f09e73c8ac2 _ZN3WTF7RunLoop11performWorkEv (libjavascriptcoregtk-4.0.so.18 + 0x19c8ac2)
#9  0x00007f09e748a439 _ZZN3WTF7RunLoopC4EvENUlPvE_4_FUNES1_ (libjavascriptcoregtk-4.0.so.18 + 0x1a8a439)
#10 0x00007f09e748b26f _ZN3WTF7RunLoopUlP8_GSourcePFiPvES3_E_4_FUNES2_S5_S3_ (libjavascriptcoregtk-4.0.so.18 + 0x1a8b26f)
#11 0x00007f09f1888f89 g_main_dispatch (libglib-2.0.so.0 + 0x5df89)
#12 0x00007f09f188c2c7 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x612c7)
#13 0x00007f09f188cbcf g_main_loop_run (libglib-2.0.so.0 + 0x61bcf)
#14 0x00007f09f201457d gtk_main (libgtk-3.so.0 + 0x21457d)
#15 0x00007f09f3f70555 _ZN14wxGUIEventLoop5DoRunEv (libwx_gtk3u_core-3.1.so.7 + 0x370555)
#16 0x00007f09f46d5d8d _ZN15wxEventLoopBase3RunEv (libwx_baseu-3.1.so.7 + 0xd5d8d)
#17 0x00007f09f46a992b _ZN16wxAppConsoleBase8MainLoopEv (libwx_baseu-3.1.so.7 + 0xa992b)
#18 0x00007f09f47187c7 _Z7wxEntryRiPPw (libwx_baseu-3.1.so.7 + 0x1187c7)
#19 0x000000000144bf9b _ZN6Slic3r3GUI7GUI_RunERNS0_14GUI_InitParamsE (.orca-slicer-wrapped + 0x104bf9b)
#20 0x000000000095403b _ZN6Slic3r3CLI3runEiPPc (.orca-slicer-wrapped + 0x55403b)
#21 0x00000000008bb564 main (.orca-slicer-wrapped + 0x4bb564)
#22 0x00007f09ebe3127e __libc_start_call_main (libc.so.6 + 0x2a27e)
#23 0x00007f09ebe31339 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a339)
#24 0x0000000000930a45 _start (.orca-slicer-wrapped + 0x530a45)
```

My printer(s) run Klipper btw. This crash happens for me only when both of the following are true:
- The printer is powered on
- I have configured its IP/hostname in orca-slicer

I 'm pretty sure it has to do with webkit trying to render MainSail's interface.

I *believe* that it crashes when trying to render MainSail's temperatures graph (even in the background, when the device tab is **not** selected). If, upon launching orca-slicer, you switch directly to the device tab you will see the interface loading until it tries to render the temperatures graph. At that point it crashes...

I hope this helps.
