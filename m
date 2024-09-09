From: "nebunebu" <nebunebu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 3.7.1 -> 3.8.0
Date: Mon, 09 Sep 2024 19:25:39 +0000
Message-ID: <339705.c2338908572@nixpkgs.nixlore.dev>
In-Reply-To: <339705@nixpkgs.nixlore.dev>
References: <339705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339705#issuecomment-2338908572
X-GitHub-Login: nebunebu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether this should be opened in a new issue or continued here.

If you built and run with `LD_DEBUG=libs ./result/bin/spotube`, when clicking the login button for spotify, the application outputs,

```txt
** (spotube:2070646): CRITICAL **: 15:05:18.929: void fl_method_channel_invoke_method(FlMethodChannel *, const gchar *, FlValue *, GCancellable *, GAsyncReadyCallback, gpointer): assertion 'FL_IS_METHOD_CHANNEL(self)' failed
   2071387:     find library=libGLX.so.1 [0]; searching
   2071387:      search path=/nix/store/fglh7b2imdi4hpk0l7x7vjmlb7rsq5z7-spotube-3.8.0/share/spotube/lib:/nix/store/raqpmam9sxp29hvlb7wpy6gmvmws8ppl-mpv-0.37.0/lib:/nix/store/4qh6habb6p26f0nwrhf13rqj0h6kp7x2-pipewire-1.0.7-jack/lib             (LD_LIBRARY_PATH)
   2071387:       trying file=/nix/store/fglh7b2imdi4hpk0l7x7vjmlb7rsq5z7-spotube-3.8.0/share/spotube/lib/libGLX.so.1
   2071387:       trying file=/nix/store/raqpmam9sxp29hvlb7wpy6gmvmws8ppl-mpv-0.37.0/lib/libGLX.so.1
   2071387:       trying file=/nix/store/4qh6habb6p26f0nwrhf13rqj0h6kp7x2-pipewire-1.0.7-jack/lib/libGLX.so.1
   2071387:      search path=/nix/store/r8qsxm85rlxzdac7988psm7gimg4dl3q-glibc-2.39-52/lib   (system search path)
   2071387:       trying file=/nix/store/r8qsxm85rlxzdac7988psm7gimg4dl3q-glibc-2.39-52/lib/libGLX.so.1
   2071387:      search cache=/nix/store/r8qsxm85rlxzdac7988psm7gimg4dl3q-glibc-2.39-52/etc/ld.so.cache
   2071387:      search path=/nix/store/r8qsxm85rlxzdac7988psm7gimg4dl3q-glibc-2.39-52/lib:/nix/store/k8aiaw3mslh4120lah1ssg3r6xa46cz1-xgcc-13.2.0-libgcc/lib         (system search path)
   2071387:       trying file=/nix/store/r8qsxm85rlxzdac7988psm7gimg4dl3q-glibc-2.39-52/lib/libGLX.so.1
   2071387:       trying file=/nix/store/k8aiaw3mslh4120lah1ssg3r6xa46cz1-xgcc-13.2.0-libgcc/lib/libGLX.so.1
   2071387:
   2071387:     find library=libGL.so.1 [0]; searching
   2071387:      search path=/nix/store/fglh7b2imdi4hpk0l7x7vjmlb7rsq5z7-spotube-3.8.0/share/spotube/lib:/nix/store/raqpmam9sxp29hvlb7wpy6gmvmws8ppl-mpv-0.37.0/lib:/nix/store/4qh6habb6p26f0nwrhf13rqj0h6kp7x2-pipewire-1.0.7-jack/lib             (LD_LIBRARY_PATH)
   2071387:       trying file=/nix/store/fglh7b2imdi4hpk0l7x7vjmlb7rsq5z7-spotube-3.8.0/share/spotube/lib/libGL.so.1
   2071387:       trying file=/nix/store/raqpmam9sxp29hvlb7wpy6gmvmws8ppl-mpv-0.37.0/lib/libGL.so.1
   2071387:       trying file=/nix/store/4qh6habb6p26f0nwrhf13rqj0h6kp7x2-pipewire-1.0.7-jack/lib/libGL.so.1
   2071387:      search path=/nix/store/r8qsxm85rlxzdac7988psm7gimg4dl3q-glibc-2.39-52/lib   (system search path)
   2071387:       trying file=/nix/store/r8qsxm85rlxzdac7988psm7gimg4dl3q-glibc-2.39-52/lib/libGL.so.1
   2071387:      search cache=/nix/store/r8qsxm85rlxzdac7988psm7gimg4dl3q-glibc-2.39-52/etc/ld.so.cache
   2071387:      search path=/nix/store/r8qsxm85rlxzdac7988psm7gimg4dl3q-glibc-2.39-52/lib:/nix/store/k8aiaw3mslh4120lah1ssg3r6xa46cz1-xgcc-13.2.0-libgcc/lib         (system search path)
   2071387:       trying file=/nix/store/r8qsxm85rlxzdac7988psm7gimg4dl3q-glibc-2.39-52/lib/libGL.so.1
   2071387:       trying file=/nix/store/k8aiaw3mslh4120lah1ssg3r6xa46cz1-xgcc-13.2.0-libgcc/lib/libGL.so.1
   2071387:
   2071387:     find library=libGLX.so.1 [0]; searching
   2071387:      search path=/nix/store/fglh7b2imdi4hpk0l7x7vjmlb7rsq5z7-spotube-3.8.0/share/spotube/lib:/nix/store/raqpmam9sxp29hvlb7wpy6gmvmws8ppl-mpv-0.37.0/lib:/nix/store/4qh6habb6p26f0nwrhf13rqj0h6kp7x2-pipewire-1.0.7-jack/lib             (LD_LIBRARY_PATH)
   2071387:       trying file=/nix/store/fglh7b2imdi4hpk0l7x7vjmlb7rsq5z7-spotube-3.8.0/share/spotube/lib/libGLX.so.1
   2071387:       trying file=/nix/store/raqpmam9sxp29hvlb7wpy6gmvmws8ppl-mpv-0.37.0/lib/libGLX.so.1
   2071387:       trying file=/nix/store/4qh6habb6p26f0nwrhf13rqj0h6kp7x2-pipewire-1.0.7-jack/lib/libGLX.so.1
   2071387:      search path=/nix/store/r8qsxm85rlxzdac7988psm7gimg4dl3q-glibc-2.39-52/lib   (system search path)
   2071387:       trying file=/nix/store/r8qsxm85rlxzdac7988psm7gimg4dl3q-glibc-2.39-52/lib/libGLX.so.1
   2071387:      search cache=/nix/store/r8qsxm85rlxzdac7988psm7gimg4dl3q-glibc-2.39-52/etc/ld.so.cache
   2071387:      search path=/nix/store/r8qsxm85rlxzdac7988psm7gimg4dl3q-glibc-2.39-52/lib:/nix/store/k8aiaw3mslh4120lah1ssg3r6xa46cz1-xgcc-13.2.0-libgcc/lib         (system search path)
   2071387:       trying file=/nix/store/r8qsxm85rlxzdac7988psm7gimg4dl3q-glibc-2.39-52/lib/libGLX.so.1
   2071387:       trying file=/nix/store/k8aiaw3mslh4120lah1ssg3r6xa46cz1-xgcc-13.2.0-libgcc/lib/libGLX.so.1
```
Merely adding `libGL` and/or `libGLU` and/or `openssl` to buildInputs does not resolve the issue.

When adding them, I am not finding a `libGLX.so` or `libGL.so` under `./result/share` either.
