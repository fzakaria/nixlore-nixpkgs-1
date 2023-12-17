From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape segmentation fault when exporting to PNG
Date: Sun, 17 Dec 2023 18:51:16 +0000
Message-ID: <274240.c1859249960@nixpkgs.nixlore.dev>
In-Reply-To: <274240@nixpkgs.nixlore.dev>
References: <274240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274240#issuecomment-1859249960
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce on NixOS a9bf124 with Inkscape 1.3.2. Here is the backtrace:
```
#0  gtk_application_set_screensaver_active (application=0x442f617461442f72, active=0) at ../gtk/gtkapplication.c:1671
#1  0x00007f04d4615fef in ss_get_active_cb (source=<optimized out>, result=<optimized out>, data=0x18cfcf0) at ../gtk/gtkapplication-dbus.c:258
#2  0x00007f04d5e29863 in g_task_return_now (task=task@entry=0x19402f0) at ../gio/gtask.c:1371
#3  0x00007f04d5e2a663 in g_task_return (type=<optimized out>, task=0x19402f0) at ../gio/gtask.c:1440
#4  g_task_return (task=0x19402f0, type=<optimized out>) at ../gio/gtask.c:1397
#5  0x00007f04d5e9276c in reply_cb (connection=<optimized out>, res=<optimized out>, user_data=0x19402f0) at ../gio/gdbusproxy.c:2571
#6  0x00007f04d5e29863 in g_task_return_now (task=task@entry=0x1941da0) at ../gio/gtask.c:1371
#7  0x00007f04d5e2a663 in g_task_return (type=<optimized out>, task=0x1941da0) at ../gio/gtask.c:1440
#8  g_task_return (task=0x1941da0, type=<optimized out>) at ../gio/gtask.c:1397
#9  0x00007f04d5e86202 in g_dbus_connection_call_done (source=0x16b75e0, result=<optimized out>, user_data=0x1941da0) at ../gio/gdbusconnection.c:5897
#10 0x00007f04d5e29863 in g_task_return_now (task=task@entry=0x19417a0) at ../gio/gtask.c:1371
#11 0x00007f04d5e29899 in complete_in_idle_cb (task=0x19417a0) at ../gio/gtask.c:1385
#12 0x00007f04d5c81f8b in g_main_dispatch (context=context@entry=0x16b7e30) at ../glib/gmain.c:3476
#13 0x00007f04d5c84ff7 in g_main_context_dispatch_unlocked (context=0x16b7e30) at ../glib/gmain.c:4284
#14 g_main_context_iterate_unlocked (context=context@entry=0x16b7e30, block=block@entry=0, dispatch=dispatch@entry=1, self=<optimized out>) at ../glib/gmain.c:4349
#15 0x00007f04d5c855cc in g_main_context_iteration (context=context@entry=0x16b7e30, may_block=may_block@entry=0) at ../glib/gmain.c:4414
#16 0x00007f04d5e58d98 in g_application_run (application=0x17da3e0, argc=<optimized out>, argv=<optimized out>) at ../gio/gapplication.c:2608
#17 0x0000000000403de6 in main ()
```
Looks like it is this upstream bug: https://gitlab.gnome.org/GNOME/gtk/-/issues/5775
A new release is planned before the end of the year.
