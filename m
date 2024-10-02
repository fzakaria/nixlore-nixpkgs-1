From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.nbd: init at 1.20.2
Date: Wed, 02 Oct 2024 22:16:23 +0000
Message-ID: <345908.rc1785304006@nixpkgs.nixlore.dev>
In-Reply-To: <345908.patch.917a11887a4d@nixpkgs.nixlore.dev>
References: <345908@nixpkgs.nixlore.dev> <345908.patch.917a11887a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345908#discussion_r1785304006
X-GitHub-Login: SigmaSquadron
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

```suggestion
assert lib.assertMsg (buildOcamlBindings -> lib.versionAtLeast ocamlPackages.ocaml.version "4.05") "OCaml bindings are not available for OCaml < 4.05";
  
```
