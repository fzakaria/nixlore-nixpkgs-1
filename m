From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs28-gtk2: remove
Date: Tue, 24 Sep 2024 11:54:44 +0000
Message-ID: <343355.rc1773193931@nixpkgs.nixlore.dev>
In-Reply-To: <343355.rc1772735031@nixpkgs.nixlore.dev>
References: <343355@nixpkgs.nixlore.dev> <343355.rc1772735031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343355#discussion_r1773193931
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -117,14 +114,11 @@
> [...]
>  assert (withGTK3 && !withNS && variant != "macport") -> withX || withPgtk;
>  
> -assert noGui -> !(withX || withGTK2 || withGTK3 || withNS || variant == "macport");
> +assert noGui -> !(withX || withGTK3 || withNS || variant == "macport");
>  assert withAcl -> stdenv.isLinux;
>  assert withAlsaLib -> stdenv.isLinux;
> -assert withGTK2 -> !(withGTK3 || withPgtk);
> -assert withGTK3 -> !withGTK2 || withPgtk;

I don't think so.

For all the effects and purposes, removing GTK2 support renders `withGtk2` as `false`.

Therefore,

```nix
assert withGTK2 -> !(withGTK3 || withPgtk); 
assert withGTK3 -> !withGTK2 || withPgtk;
```

renders as

```nix
assert false -> !(withGTK3 || withPgtk); 
assert withGTK3 -> true || withPgtk;
```
effectively no-op.

Further, `assert withGTK3 -> withPgtk;` would be problematic: 
- GTK3 libraries are used in both GTK3-X11 and PGTK (the Wayland-friendly) frontends;
- however, specific libs and flags for PGTK are not compatible with GTK3-X11. (Indeed, using emacs-pgtk in a X11 wm emits a warning.)

On the other hand, the reversed `assert withPgtk -> withGTK3;` is already covered by the line 124, ` assert withPgtk -> withGTK3 && !withX;`.
