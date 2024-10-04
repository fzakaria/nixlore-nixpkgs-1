From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Fri, 04 Oct 2024 08:41:04 +0000
Message-ID: <344875.c2393161467@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2393161467
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's still an issue.

As soon as I enter my registration number, it shut down with this error:
```
❯ RUST_BACKTRACE=full ./result/bin/workspacesclient
Gtk-Message: 10:41:41.816: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libcolorreload-gtk-module.so: undefined symbol: gtk_module_display_init
Gtk-Message: 10:41:44.496: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libcolorreload-gtk-module.so: undefined symbol: gtk_module_display_init
thread 'main' panicked at 'failed to execute process: Os { code: 2, kind: NotFound, message: "No such file or directory" }', /codebuild/output/src253403243/src/git-codecommit.us-west-2.amazonaws.com/v1/repos/SoloClient/src/linux/client/src/action_handlers.rs:59:10
stack backtrace:
   0:     0x55d8ddc62de1 - <unknown>
   1:     0x55d8ddc9228f - <unknown>
   2:     0x55d8ddc5e8a7 - <unknown>
   3:     0x55d8ddc62bf5 - <unknown>
   4:     0x55d8ddc64363 - <unknown>
   5:     0x55d8ddc640f4 - <unknown>
   6:     0x55d8ddc648e9 - <unknown>
   7:     0x55d8ddc647e7 - <unknown>
   8:     0x55d8ddc63246 - <unknown>
   9:     0x55d8ddc64532 - <unknown>
  10:     0x55d8dd9603a3 - <unknown>
  11:     0x55d8dd960843 - <unknown>
  12:     0x55d8dda215ae - <unknown>
  13:     0x55d8dda00fa2 - <unknown>
  14:     0x7f755737a13e - g_closure_invoke
                               at /tmp/build-artifacts.sh-QY4Hz/build/sources/glib-2.80.0/build/../gobject/gclosure.c:834:7
  15:     0x7f755738f803 - signal_emit_unlocked_R
                               at /tmp/build-artifacts.sh-QY4Hz/build/sources/glib-2.80.0/build/../gobject/gsignal.c:3888:8
  16:     0x7f7557392415 - signal_emit_valist_unlocked
                               at /tmp/build-artifacts.sh-QY4Hz/build/sources/glib-2.80.0/build/../gobject/gsignal.c:3520:7
  17:     0x7f755739bf68 - g_signal_emit_valist
                               at /tmp/build-artifacts.sh-QY4Hz/build/sources/glib-2.80.0/build/../gobject/gsignal.c:3263:7
  18:     0x7f755739c033 - g_signal_emit
                               at /tmp/build-artifacts.sh-QY4Hz/build/sources/glib-2.80.0/build/../gobject/gsignal.c:3583:3
  19:     0x7f7558b0b0ab - _ZN22ScriptMessageClientGtk14didPostMessageERN6WebKit12WebPageProxyEONS0_13FrameInfoDataERN3API12ContentWorldERN7WebCore21SerializedScriptValueE
  20:     0x7f7558bb2d13 - _ZN6WebKit29WebUserContentControllerProxy14didPostMessageEN3WTF23ObjectIdentifierGenericINS_26WebPageProxyIdentifierTypeENS1_38ObjectIdentifierMainThreadAccessTraitsImEEmLNS1_33SupportsObjectIdentifierNullStateE1EEEONS_13FrameInfoDataENS2_INS_34ScriptMessageHandlerIdentifierTypeES5_mLS6_1EEESt4spanIKhLm18446744073709551615EEONS1_17CompletionHandlerIFvSE_RKNS1_6StringEEEE
  21:     0x7f7558680bcb - _ZN3IPC18handleMessageAsyncIN8Messages29WebUserContentControllerProxy14DidPostMessageEN6WebKit29WebUserContentControllerProxyES5_FvN3WTF23ObjectIdentifierGenericINS4_26WebPageProxyIdentifierTypeENS6_38ObjectIdentifierMainThreadAccessTraitsImEEmLNS6_33SupportsObjectIdentifierNullStateE1EEEONS4_13FrameInfoDataENS7_INS4_34ScriptMessageHandlerIdentifierTypeESA_mLSB_1EEESt4spanIKhLm18446744073709551615EEONS6_17CompletionHandlerIFvSJ_RKNS6_6StringEEEEEEEvRNS_10ConnectionERNS_7DecoderEPT0_MT1_T2_
  22:     0x7f7558681648 - _ZThn16_N6WebKit29WebUserContentControllerProxy17didReceiveMessageERN3IPC10ConnectionERNS1_7DecoderE
  23:     0x7f7558961aca - _ZN3IPC18MessageReceiverMap15dispatchMessageERNS_10ConnectionERNS_7DecoderE
  24:     0x7f7558a8e99d - _ZThn32_N6WebKit15WebProcessProxy17didReceiveMessageERN3IPC10ConnectionERNS1_7DecoderE
  25:     0x7f755895d105 - _ZN3IPC10Connection15dispatchMessageEN3WTF9UniqueRefINS_7DecoderEEE
  26:     0x7f755895db37 - _ZN3IPC10Connection24dispatchIncomingMessagesEv
  27:     0x7f75569c89f2 - _ZN3WTF7RunLoop11performWorkEv
  28:     0x7f7556a8a369 - _ZZN3WTF7RunLoopC4EvENUlPvE_4_FUNES1_
  29:     0x7f7556a8b19f - _ZN3WTF7RunLoopUlP8_GSourcePFiPvES3_E_4_FUNES2_S5_S3_
  30:     0x7f7557264228 - g_main_dispatch
                               at /tmp/build-artifacts.sh-QY4Hz/build/sources/glib-2.80.0/build/../glib/gmain.c:3344:28
  31:     0x7f7557267098 - g_main_context_dispatch_unlocked
                               at /tmp/build-artifacts.sh-QY4Hz/build/sources/glib-2.80.0/build/../glib/gmain.c:4152:7
  32:     0x7f7557267098 - g_main_context_iterate_unlocked
                               at /tmp/build-artifacts.sh-QY4Hz/build/sources/glib-2.80.0/build/../glib/gmain.c:4217:5
  33:     0x7f7557267733 - g_main_context_iteration
                               at /tmp/build-artifacts.sh-QY4Hz/build/sources/glib-2.80.0/build/../glib/gmain.c:4282:12
  34:     0x7f75570e7e85 - g_application_run
                               at /tmp/build-artifacts.sh-QY4Hz/build/sources/glib-2.80.0/build/../gio/gapplication.c:2712:7
  35:     0x55d8dda02227 - <unknown>
  36:     0x55d8dd969e6a - <unknown>
  37:     0x55d8dd960c7b - <unknown>
  38:     0x55d8dd960c23 - <unknown>
  39:     0x55d8dd960c39 - <unknown>
  40:     0x55d8ddc56c6b - <unknown>
  41:     0x55d8dd960d35 - <unknown>
  42:     0x7f7554d4d14e - __libc_start_call_main
  43:     0x7f7554d4d209 - __libc_start_main@@GLIBC_2.34
  44:     0x55d8dd960b55 - <unknown>
  45:                0x0 - <unknown>
```
