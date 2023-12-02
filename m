From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: 120.0-1 -> 120.0.1-1
Date: Sat, 02 Dec 2023 21:15:41 +0000
Message-ID: <271593.c1837255475@nixpkgs.nixlore.dev>
In-Reply-To: <271593@nixpkgs.nixlore.dev>
References: <271593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271593#issuecomment-1837255475
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick review+merge. Works for me.

Something very strange is that the first time I ran after rebuilding on master is that librewolf crashed once after going through Profile Manager... but it doesn't seem to be recurring. Could be that I got myself into an invalid state, could be an upstream bug, could be a cosmic ray, not sure. I don't _think_ this happened when I was testing this on my branch, but I'm not sure.

Wonder if its a latent condition caused by the broken Librewolf 120.0-1 build somehow. If that's the case, it may be somewhat unavoidable that people who ran the broken build will get a segfault the first time they start. If I can confirm this, by ensuring that 120.0-1 -> 120.0.1-1 causes this reliably but 119 -> 120.0.1-1 does not, then I guess there's not much to be done.
```c
#0  __pthread_kill_implementation (threadid=<optimized out>, signo=signo@entry=11, no_tid=no_tid@entry=0) at pthread_kill.c:44
#1  0x00007f33e1dc4de3 in __pthread_kill_internal (signo=11, threadid=<optimized out>) at pthread_kill.c:78
#2  0x00007f33e1d759c6 in __GI_raise (sig=11) at ../sysdeps/posix/raise.c:26
#3  0x00007f33dcf36b77 in nsProfileLock::FatalSignalHandler(int, siginfo_t*, void*) () from /nix/store/vl8y2lz4n54vpfrdw6qmgclhdlq8ikz3-librewolf-120.0.1-1/lib/librewolf/libxul.so
#4  0x00007f33dd862726 in WasmTrapHandler(int, siginfo_t*, void*) () from /nix/store/vl8y2lz4n54vpfrdw6qmgclhdlq8ikz3-librewolf-120.0.1-1/lib/librewolf/libxul.so
#5  <signal handler called>
#6  __GI_getenv (name=name@entry=0x7f33e1ed2f18 "LANGUAGE") at getenv.c:31
#7  0x00007f33e1d6fcd4 in guess_category_value (categoryname=0x7f33e1eb8493 <_nl_category_names+51> "LC_MESSAGES", category=5) at dcigettext.c:1569
#8  __dcigettext (domainname=domainname@entry=0x7f33e0468678 "glib20", msgid1=msgid1@entry=0x7f33e02b5cf1 "Operation was cancelled", msgid2=msgid2@entry=0x0, plural=plural@entry=0, n=n@entry=0, category=category@entry=5) at dcigettext.c:647
#9  0x00007f33e1d6ee13 in __GI___dcgettext (domainname=domainname@entry=0x7f33e0468678 "glib20", msgid=msgid@entry=0x7f33e02b5cf1 "Operation was cancelled", category=category@entry=5) at dcgettext.c:47
#10 0x00007f33e03f26ae in g_dgettext (domain=domain@entry=0x7f33e0468678 "glib20", msgid=msgid@entry=0x7f33e02b5cf1 "Operation was cancelled") at ../glib/ggettext.c:404
#11 0x00007f33e03f26c9 in glib_gettext (str=str@entry=0x7f33e02b5cf1 "Operation was cancelled") at ../glib/ggettext.c:133
#12 0x00007f33e01b16cc in g_cancellable_set_error_if_cancelled (cancellable=cancellable@entry=0x7f33e1b347e0, error=error@entry=0x7f33d35fccc8) at ../gio/gcancellable.c:323
#13 0x00007f33e02048a1 in g_socket_send_message_with_timeout (socket=0x7f33d5149560, address=address@entry=0x0, vectors=vectors@entry=0x7f33d35fccd0, num_vectors=num_vectors@entry=1, messages=0x0, num_messages=0, flags=0, timeout_us=0, bytes_written=0x7f33d35fcc60, cancellable=0x7f33e1b347e0, error=0x7f33d35fccc8) at ../gio/gsocket.c:4972
#14 0x00007f33e0204e4e in g_socket_send_message (socket=<optimized out>, address=address@entry=0x0, vectors=vectors@entry=0x7f33d35fccd0, num_vectors=num_vectors@entry=1, messages=messages@entry=0x0, num_messages=num_messages@entry=0, flags=0, cancellable=0x7f33e1b347e0, error=0x7f33d35fccc8) at ../gio/gsocket.c:4886
#15 0x00007f33e027efd0 in write_message_continue_writing (data=0x7f33b4714430) at ../gio/gdbusprivate.c:1046
#16 0x00007f33e027f23b in write_message_async (worker=<optimized out>, data=0x0, callback=<optimized out>, user_data=<optimized out>) at ../gio/gdbusprivate.c:1149
#17 0x00007f33e027f522 in continue_writing (worker=0x7f33d711a580) at ../gio/gdbusprivate.c:1554
#18 0x00007f33e027f5e9 in continue_writing_in_idle_cb (user_data=<optimized out>) at ../gio/gdbusprivate.c:1575
#19 0x00007f33e0404f8b in g_main_dispatch (context=context@entry=0x7f33e1beb450) at ../glib/gmain.c:3476
#20 0x00007f33e0407ff7 in g_main_context_dispatch_unlocked (context=0x7f33e1beb450) at ../glib/gmain.c:4284
#21 g_main_context_iterate_unlocked (context=0x7f33e1beb450, block=block@entry=1, dispatch=dispatch@entry=1, self=<optimized out>) at ../glib/gmain.c:4349
#22 0x00007f33e04087ef in g_main_loop_run (loop=0x7f33d7117c30) at ../glib/gmain.c:4551
#23 0x00007f33e027e586 in gdbus_shared_thread_func (user_data=0x7f33d7125040) at ../gio/gdbusprivate.c:284
#24 0x00007f33e0434c6d in g_thread_proxy (data=0x7f33d711eab0) at ../glib/gthread.c:831
#25 0x00007f33e1dc3084 in start_thread (arg=<optimized out>) at pthread_create.c:444
#26 0x00007f33e1e4560c in clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:78
```
---

Edit: I think it's probably not important. I tested a bit and while it's somewhat inconsistent, it seems to only happen on profile upgrade/downgrade, and not even consistently. Could be wrong, though, as I haven't attempted to rigorously reproduce it. But I got the crash at least once on 119, which suggests its not new.
