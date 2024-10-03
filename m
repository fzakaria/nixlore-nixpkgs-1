From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.nbd: init at 1.20.2
Date: Thu, 03 Oct 2024 04:02:02 +0000
Message-ID: <345908.rc1785601844@nixpkgs.nixlore.dev>
In-Reply-To: <345908.rc1785304006@nixpkgs.nixlore.dev>
References: <345908@nixpkgs.nixlore.dev> <345908.rc1785304006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345908#discussion_r1785601844
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnbd/package.nix b/pkgs/by-name/li/libnbd/package.nix
> @@ -1,16 +1,24 @@
> [...]
> +  fuse3,
> +  gnutls,
> +  autoreconfHook,
>  }:
> 
> +lib.throwIf (buildOcamlBindings && !lib.versionAtLeast ocamlPackages.ocaml.version "4.05")
> +  "OCaml binding are not available for OCaml < 4.05"
> +

Why? Don’t failing asserts break evaluation?
