From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: 1.14.10 -> 1.16.0
Date: Fri, 17 Jan 2025 10:25:28 +0000
Message-ID: <373891.c2597914987@nixpkgs.nixlore.dev>
In-Reply-To: <373891@nixpkgs.nixlore.dev>
References: <373891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373891#issuecomment-2597914987
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed steamtinkerlaunch and I still get the same issue with mesa git (which isn't running).

```
Updating 1/7…
F: Calling system helper: GetRevokefsFd
F: Calling system helper: GetRevokefsFd
F: flatpak_dir_pull: Using commit b2c98f3f3b82c2ddf9ba1b84c97f58721e77c96fa251587a9ed5e2d02f69d4cc for pull of ref runtime/org.freedesktop.Platform.GL.mesa-git/x86_64/23.08 from remote flathub-beta
Updating 1/7…                        0%  0 bytes/s
Updating 1/7… ████████████████████ 100%
/nix/store/vsb70qwjyvj0cr55dahzdsr6xd9rnmrj-fuse-3.16.2-bin/bin/fusermount3: failed to unmount /var/tmp/flatpak-cache-JGKO02/org.freedesktop.Platform.GL.mesa-git-3TG6Z2: Operation not permitted
Warning: Could not unmount revokefs-fuse filesystem at /var/tmp/flatpak-cache-JGKO02/org.freedesktop.Platform.GL.mesa-git-3TG6Z2: Child process exited with code 1
/nix/store/vsb70qwjyvj0cr55dahzdsr6xd9rnmrj-fuse-3.16.2-bin/bin/fusermount3: failed to unmount /var/tmp/flatpak-cache-JGKO02/org.freedesktop.Platform.GL.mesa-git-3TG6Z2: Operation not permitted
Warning: Could not unmount revokefs-fuse filesystem at /var/tmp/flatpak-cache-JGKO02/org.freedesktop.Platform.GL.mesa-git-3TG6Z2: Child process exited with code 1
F: Calling system helper: CancelPull
F: Calling system helper: CancelPull

(flatpak update:5393): GLib-CRITICAL **: 05:24:45.010: g_propagate_error: assertion 'src != NULL' failed

(flatpak update:5393): GLib-CRITICAL **: 05:24:45.011: g_error_copy: assertion 'error != NULL' failed

(flatpak update:5393): GLib-CRITICAL **: 05:24:45.011: g_propagate_error: assertion 'src != NULL' failed
**
GLib:ERROR:../glib/gerror.c:681:g_propagate_prefixed_error: assertion failed: (*dest != NULL)
Bail out! GLib:ERROR:../glib/gerror.c:681:g_propagate_prefixed_error: assertion failed: (*dest != NULL)
Aborted (core dumped)
```

I don't have this issue on 1.14.10
