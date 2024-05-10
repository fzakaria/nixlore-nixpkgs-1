From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uucp: fix on Darwin (and with `pkgsLLVM`)
Date: Fri, 10 May 2024 18:33:18 +0000
Message-ID: <310531.rc1597087010@nixpkgs.nixlore.dev>
In-Reply-To: <310531.rc1596580479@nixpkgs.nixlore.dev>
References: <310531@nixpkgs.nixlore.dev> <310531.rc1596580479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310531#discussion_r1597087010
X-GitHub-Login: rrbutani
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

good catch, thanks!
