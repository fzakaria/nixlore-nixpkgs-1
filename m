From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Geary's WebkitGTK bwrap sandboxing crashes
Date: Thu, 09 Jan 2025 20:00:50 +0000
Message-ID: <372459.c2581146260@nixpkgs.nixlore.dev>
In-Reply-To: <372459@nixpkgs.nixlore.dev>
References: <372459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372459#issuecomment-2581146260
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SIGSEGV bt:
```
0x00007ffff74279e2 in __printf_buffer_init_end (mode=__printf_buffer_mode_asprintf, end=0x7fffffff99c8 "\003", base=0x7fffffff9900 "\001", buf=0x7fffffff98d8) at ../include/printf_buffer.h:124                   
124	  buf->write_base = base;
(gdb) bt
#0  0x00007ffff74279e2 in __printf_buffer_init_end (mode=__printf_buffer_mode_asprintf, end=0x7fffffff99c8 "\003", base=0x7fffffff9900 "\001", buf=0x7fffffff98d8) at ../include/printf_buffer.h:124
#1  __printf_buffer_init (mode=__printf_buffer_mode_asprintf, len=200, base=0x7fffffff9900 "\001", buf=0x7fffffff98d8) at ../include/printf_buffer.h:137
#2  __vasprintf_internal (result_ptr=result_ptr@entry=0x7fffffff9a28, format=0x7ffff7863276 "%s: assertion '%s' failed", format@entry=0x7fffffff9a28 "", args=0x7fffffff9b18, args@entry=0x7ffff7863276, 
    mode_flags=mode_flags@entry=2) at vasprintf.c:99
#3  0x00007ffff74c151a in __vasprintf_chk (result_ptr=result_ptr@entry=0x7fffffff9a28, flag=flag@entry=2, format=format@entry=0x7fffffff9a28 "", ap=ap@entry=0x7ffff7863276) at vasprintf_chk.c:36
#4  0x00007ffff785989e in vasprintf (__ap=0x7ffff7863276, __fmt=0x7fffffff9a28 "", __ptr=0x7fffffff9a28) at /nix/store/lw21wr626v5sdcaxxkv2k4zf1121hfc9-glibc-2.40-36-dev/include/bits/stdio2.h:275
#5  g_vasprintf (string=string@entry=0x7fffffff9a28, format=format@entry=0x7ffff7863276 "%s: assertion '%s' failed", args=args@entry=0x7fffffff9b18) at ../glib/gprintf.c:341
#6  0x00007ffff782326d in g_strdup_vprintf (format=format@entry=0x7ffff7863276 "%s: assertion '%s' failed", args=args@entry=0x7fffffff9b18) at ../glib/gstrfuncs.c:511
#7  0x00007ffff7808275 in format_string (out_allocated_string=<synthetic pointer>, args=0x7fffffff9b18, format=0x7ffff7863276 "%s: assertion '%s' failed") at ../glib/gmessages.c:3436
#8  g_logv (log_domain=0x7ffff7705f11 "GLib-GIO", log_level=G_LOG_LEVEL_CRITICAL, format=0x7ffff7863276 "%s: assertion '%s' failed", args=args@entry=0x7fffffff9b18) at ../glib/gmessages.c:1173
#9  0x00007ffff78086ff in g_log (log_domain=log_domain@entry=0x7ffff7705f11 "GLib-GIO", log_level=log_level@entry=G_LOG_LEVEL_CRITICAL, format=format@entry=0x7ffff7863276 "%s: assertion '%s' failed")
    at ../glib/gmessages.c:1315
#10 0x00007ffff7809729 in g_return_if_fail_warning (log_domain=log_domain@entry=0x7ffff7705f11 "GLib-GIO", pretty_function=pretty_function@entry=0x7ffff7730830 <__func__.7> "g_task_propagate_boolean", 
    expression=expression@entry=0x7ffff7709d99 "G_IS_TASK (task)") at ../glib/gmessages.c:3000
#11 0x00007ffff765ea1a in g_task_propagate_boolean (task=0x0, error=error@entry=0x7fffffff9c40) at ../gio/gtask.c:2008
#12 0x00007ffff765bc3b in g_subprocess_wait_finish (subprocess=subprocess@entry=0x0, result=<optimized out>, error=error@entry=0x7fffffff9c40) at ../gio/gsubprocess.c:828
#13 0x00007ffff765bff1 in g_subprocess_wait_check_finish (subprocess=0x0, result=<optimized out>, error=0x7fffffff9c40) at ../gio/gsubprocess.c:983
#14 0x00007ffff022a10b in WebKit::waitUntilSyncedOrDie(_GSubprocess*, int)::$_0::operator()(_GObject*, _GAsyncResult*, void*) const (source=0x7fffffff98d8, result=0x7ffff7863276, this=<optimized out>, 
    data=<optimized out>) at /build/webkitgtk-2.46.4/Source/WebKit/UIProcess/Launcher/glib/XDGDBusProxy.cpp:143
#15 WebKit::waitUntilSyncedOrDie(_GSubprocess*, int)::$_0::__invoke(_GObject*, _GAsyncResult*, void*) (source=0x7fffffff98d8, result=0x7ffff7863276, data=0x0)
    at /build/webkitgtk-2.46.4/Source/WebKit/UIProcess/Launcher/glib/XDGDBusProxy.cpp:140
#16 0x00007fffcd015110 in ?? ()
#17 0x00007fffcd020fd0 in ?? ()
#18 0x0000000000000000 in ?? ()
```
