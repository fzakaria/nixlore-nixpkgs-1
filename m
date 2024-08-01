From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Thu, 01 Aug 2024 11:08:08 +0000
Message-ID: <331491.rc1699963455@nixpkgs.nixlore.dev>
In-Reply-To: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1699963455
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  libXfixes,
> +  libXi,
> +  libXinerama,
> +  libXrandr,
> +  libXrender,
> +  zlib,
> +  udev,
> +}:

For fetching the source, we need a variable for the version, but with an underscore instead of a dot:

```suggestion
}:
let
  version = "1.3";
  versionUnderscore = "${lib.replaceStrings [ "." ] [ "_" ] version}";
in
```
