From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix default values of withFoo flags after overrideAttrs
Date: Tue, 17 Dec 2024 05:35:41 +0000
Message-ID: <365784.rc1887923029@nixpkgs.nixlore.dev>
In-Reply-To: <365784.patch.19e5b177f1f4@nixpkgs.nixlore.dev>
References: <365784@nixpkgs.nixlore.dev> <365784.patch.19e5b177f1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365784#discussion_r1887923029
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -62,53 +62,41 @@
> [...]
> -  withAthena ? false,
> -  withCsrc ? true,
> -  withDbus ? stdenv.hostPlatform.isLinux,
> -  withGTK3 ? withPgtk && !noGui,
> -  withGlibNetworking ? withPgtk || withGTK3 || (withX && withXwidgets),
> -  withGpm ? stdenv.hostPlatform.isLinux,
> -  withImageMagick ? lib.versionOlder version "27" && (withX || withNS),
> +  withNativeCompilation ? throw "dummy value for backward compatibility, should never be evaled",

Probably we need a better way to handle this.

The indention of keeping this optional flags is to keep backward compatibility for the `.override` interface: `emacs29-pgtk.override { withXwidgets = false; }`.
