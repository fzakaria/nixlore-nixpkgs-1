From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Fri, 28 Feb 2025 11:19:58 +0000
Message-ID: <375328.rc1975246741@nixpkgs.nixlore.dev>
In-Reply-To: <375328.patch.75507ec6f8c4@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.patch.75507ec6f8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1975246741
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src = fetchFromGitea {
> +    fetchSubmodules = true;
> +    domain = "codeberg.org";
> +    owner = "xrsh";
> +    repo = "xrsh";
> +    url = "https://codeberg.org/xrsh/xrsh.git";
> +    rev = "435ac2fc51d5966a86607bb5ede3661a210157d4";
> +    hash = "sha256-g+YxeExomlWHF7suzlPjUlZe6eXa9MPA10bCoifQO1I=";

The hash appears to be wrong:

```suggestion
    hash = "sha256-R4xkbZYjyi+TVPhv07c45o4x8AqeZGBS/u8Pw/aZWvc=";
```

This is a common mistake, which usually happens when you forget to update the hash, but since the old one is already cached in your system (becoming a [fixed-output derivation](https://wiki.nixos.org/wiki/Glossary)), the build succeeds and no error is raised.

I usually always set all hashes to an empty string `hash = ""` when updating things so I avoid this issue.
