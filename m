From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uucp: fix on Darwin (and with `pkgsLLVM`)
Date: Fri, 10 May 2024 10:30:53 +0000
Message-ID: <310531.rc1596580479@nixpkgs.nixlore.dev>
In-Reply-To: <310531.patch.1e1d654bd9cb@nixpkgs.nixlore.dev>
References: <310531@nixpkgs.nixlore.dev> <310531.patch.1e1d654bd9cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310531#discussion_r1596580479
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uucp/default.nix b/pkgs/tools/misc/uucp/default.nix
> @@ -1,27 +1,40 @@
> [...]
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +  };
> +
>    meta = {
>      description = "Unix-unix cp over serial line, also includes cu program";
> +    mainProgram = finalAttrs.pname;

nit: mainProgram doesn't change with pname.
```suggestion
    mainProgram = "uucp";
```
