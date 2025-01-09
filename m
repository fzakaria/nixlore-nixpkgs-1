From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Geary's WebkitGTK bwrap sandboxing crashes
Date: Thu, 09 Jan 2025 19:57:56 +0000
Message-ID: <372459.c2581141401@nixpkgs.nixlore.dev>
In-Reply-To: <372459@nixpkgs.nixlore.dev>
References: <372459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372459#issuecomment-2581141401
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the speedy reply!

Here's the backtrace, although there's 2 SIGTRAP before the SIGSEGV:
```
#0  g_log_structured_array (log_level=<optimized out>, fields=0x7ffcbb77da10, n_fields=3) at ../glib/gmessages.c:426
#1  0x00007f6e4f37e1ce in g_log_default_handler (log_domain=log_domain@entry=0x0, log_level=log_level@entry=6, 
    message=message@entry=0x4f10c00 "Failed to fully launch dbus-proxy: Child process exited with code 1", unused_data=unused_data@entry=0x0) at ../glib/gmessages.c:3357
#2  0x00007f6e4f37e440 in g_logv (log_domain=0x0, log_level=G_LOG_LEVEL_ERROR, format=<optimized out>, args=args@entry=0x7ffcbb77db60) at ../glib/gmessages.c:1246
#3  0x00007f6e4f37e6ff in g_log (log_domain=<optimized out>, log_level=<optimized out>, format=<optimized out>) at ../glib/gmessages.c:1315
#4  0x00007f6e47da00df in WebKit::XDGDBusProxy::launch (this=0x7f6e250781c8, webProcessLaunchOptions=...) at /build/webkitgtk-2.46.4/Source/WebKit/UIProcess/Launcher/glib/XDGDBusProxy.cpp:175
#5  0x00007f6e47d9a67e in WebKit::bubblewrapSpawn (launcher=launcher@entry=0x4fa03f0, launchOptions=..., dbusProxy=..., argv=argv@entry=0x7ffcbb77e0c0, error=error@entry=0x7ffcbb77e140)
    at /build/webkitgtk-2.46.4/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp:908
#6  0x00007f6e47d9dfc3 in WebKit::ProcessLauncher::launchProcess (this=0x7f6e25078180) at /build/webkitgtk-2.46.4/Source/WebKit/UIProcess/Launcher/glib/ProcessLauncherGLib.cpp:238
#7  0x00007f6e47bcc4a4 in WebKit::ProcessLauncher::create (client=0x7f6e25001218, launchOptions=...) at /build/webkitgtk-2.46.4/Source/WebKit/UIProcess/Launcher/ProcessLauncher.h:140
#8  WebKit::AuxiliaryProcessProxy::connect (this=0x7f6e25001200) at /build/webkitgtk-2.46.4/Source/WebKit/UIProcess/AuxiliaryProcessProxy.cpp:182
#9  0x00007f6e47ca3c0c in WebKit::WebProcessProxy::create (processPool=..., websiteDataStore=<optimized out>, lockdownMode=<optimized out>, isPrewarmed=<optimized out>, 
    crossOriginMode=WebCore::CrossOriginMode::Shared, shouldLaunchProcess=<optimized out>) at /build/webkitgtk-2.46.4/Source/WebKit/UIProcess/WebProcessProxy.cpp:263
#10 0x00007f6e47c932e0 in WebKit::WebProcessPool::createNewWebProcess (this=0x0, this@entry=0x7f6e25034100, websiteDataStore=0x0, websiteDataStore@entry=0x7f6e25054400, 
    lockdownMode=WebKit::WebProcessProxy::LockdownMode::Disabled, isPrewarmed=WebKit::WebProcessProxy::IsPrewarmed::No, crossOriginMode=WebCore::CrossOriginMode::Shared)
    at /build/webkitgtk-2.46.4/Source/WebKit/UIProcess/WebProcessPool.cpp:765
#11 0x00007f6e47c94ad6 in WebKit::WebProcessPool::processForRegistrableDomain (this=0x7f6e25034100, websiteDataStore=..., registrableDomain=..., lockdownMode=<optimized out>, pageConfiguration=...)
    at /build/webkitgtk-2.46.4/Source/WebKit/UIProcess/WebProcessPool.cpp:1181
#12 0x00007f6e47c2d250 in WebKit::WebPageProxy::launchProcess (this=this@entry=0x7f6e25000c40, site=..., reason=reason@entry=WebKit::WebPageProxy::ProcessLaunchReason::InitialProcess)
    at /build/webkitgtk-2.46.4/Source/WebKit/UIProcess/WebPageProxy.cpp:1200
#13 0x00007f6e47c334cd in WebKit::WebPageProxy::loadData (this=0x7f6e25000c40, data=..., type=..., encoding=..., baseURL=..., userData=<optimized out>, shouldOpenExternalURLsPolicy=<optimized out>)
    at /build/webkitgtk-2.46.4/Source/WebKit/UIProcess/WebPageProxy.cpp:2012
#14 0x00007f6e47c33f9f in WebKit::WebPageProxy::loadData (this=0x0, data=..., type=..., encoding=..., baseURL=..., userData=<optimized out>)
    at /build/webkitgtk-2.46.4/Source/WebKit/UIProcess/WebPageProxy.cpp:2025
#15 0x00007f6e47d2bee8 in webkit_web_view_load_html (webView=<optimized out>, content=<optimized out>, baseURI=0x7f6e4f92ef46 "geary:body")
    at /build/webkitgtk-2.46.4/Source/WebKit/UIProcess/API/glib/WebKitWebView.cpp:3367
#16 0x00007f6e4f6a9eb3 in components_web_view_load_html () from /nix/store/mbgzrgkb85xc32j4p9jahs9g4lj2jq1j-geary-46.0/lib/geary/libgeary-client-46.0.so
#17 0x00007f6e4f7042fb in conversation_message_load_message_body_co.isra () from /nix/store/mbgzrgkb85xc32j4p9jahs9g4lj2jq1j-geary-46.0/lib/geary/libgeary-client-46.0.so
#18 0x00007f6e4f1d3334 in g_task_return_now (task=task@entry=0x4f81ee0) at ../gio/gtask.c:1361
#19 0x00007f6e4f1d40db in g_task_return (type=<optimized out>, task=0x4f81ee0) at ../gio/gtask.c:1430
#20 g_task_return (task=0x4f81ee0, type=<optimized out>) at ../gio/gtask.c:1387
#21 0x00007f6e4f77a689 in geary_app_email_store_fetch_email_async_co.isra () from /nix/store/mbgzrgkb85xc32j4p9jahs9g4lj2jq1j-geary-46.0/lib/geary/libgeary-client-46.0.so
#22 0x00007f6e4f1d3334 in g_task_return_now (task=task@entry=0x4f828d0) at ../gio/gtask.c:1361
#23 0x00007f6e4f1d40db in g_task_return (type=<optimized out>, task=0x4f828d0) at ../gio/gtask.c:1430
#24 g_task_return (task=0x4f828d0, type=<optimized out>) at ../gio/gtask.c:1387
#25 0x00007f6e4f779cfe in geary_app_email_store_do_folder_operation_async_co.isra () from /nix/store/mbgzrgkb85xc32j4p9jahs9g4lj2jq1j-geary-46.0/lib/geary/libgeary-client-46.0.so
#26 0x00007f6e4f1d3334 in g_task_return_now (task=task@entry=0x4fa5dd0) at ../gio/gtask.c:1361
#27 0x00007f6e4f1d40db in g_task_return (type=<optimized out>, task=0x4fa5dd0) at ../gio/gtask.c:1430
#28 g_task_return (task=0x4fa5dd0, type=<optimized out>) at ../gio/gtask.c:1387
#29 0x00007f6e4f7f4b0f in geary_imap_engine_minimal_folder_real_close_async_co.isra () from /nix/store/mbgzrgkb85xc32j4p9jahs9g4lj2jq1j-geary-46.0/lib/geary/libgeary-client-46.0.so
#30 0x00007f6e4f1d3334 in g_task_return_now (task=task@entry=0x4cdf730) at ../gio/gtask.c:1361
#31 0x00007f6e4f1d40db in g_task_return (type=<optimized out>, task=0x4cdf730) at ../gio/gtask.c:1430
#32 g_task_return (task=0x4cdf730, type=<optimized out>) at ../gio/gtask.c:1387
#33 0x00007f6e4f800fbe in geary_imap_engine_replay_operation_wait_for_ready_async_co.isra () from /nix/store/mbgzrgkb85xc32j4p9jahs9g4lj2jq1j-geary-46.0/lib/geary/libgeary-client-46.0.so
#34 0x00007f6e4f1d3334 in g_task_return_now (task=task@entry=0x4fa9420) at ../gio/gtask.c:1361
#35 0x00007f6e4f1d40db in g_task_return (type=<optimized out>, task=0x4fa9420) at ../gio/gtask.c:1430
#36 g_task_return (task=0x4fa9420, type=<optimized out>) at ../gio/gtask.c:1387
#37 0x00007f6e4f82b104 in geary_nonblocking_lock_real_wait_async_co () from /nix/store/mbgzrgkb85xc32j4p9jahs9g4lj2jq1j-geary-46.0/lib/geary/libgeary-client-46.0.so
#38 0x00007f6e4f87484d in _geary_scheduler_scheduled_instance_on_callback_gsource_func () from /nix/store/mbgzrgkb85xc32j4p9jahs9g4lj2jq1j-geary-46.0/lib/geary/libgeary-client-46.0.so
#39 0x00007f6e4f370c1e in g_idle_dispatch (source=0x4cc1330, callback=0x7f6e4f874810 <_geary_scheduler_scheduled_instance_on_callback_gsource_func>, user_data=0x4cdc570) at ../glib/gmain.c:6243
#40 0x00007f6e4f373571 in g_main_dispatch (context=0x2174340) at ../glib/gmain.c:3357
--Type <RET> for more, q to quit, c to continue without paging--
#41 g_main_context_dispatch_unlocked (context=context@entry=0x2174340) at ../glib/gmain.c:4208
#42 0x00007f6e4f3756b0 in g_main_context_iterate_unlocked (context=context@entry=0x2174340, block=block@entry=1, dispatch=dispatch@entry=1, self=<optimized out>) at ../glib/gmain.c:4273
#43 0x00007f6e4f375e9c in g_main_context_iteration (context=context@entry=0x2174340, may_block=may_block@entry=1) at ../glib/gmain.c:4338
#44 0x00007f6e4f204b1d in g_application_run (application=0x215f910, argc=1, argv=<optimized out>) at ../gio/gapplication.c:2715
#45 0x0000000000402113 in main ()
```
commit used : d70bd19e0a38 ( https://github.com/NixOS/nixpkgs/commit/d70bd19e0a38 )
