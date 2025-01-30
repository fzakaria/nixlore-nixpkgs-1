From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-nautilus: init at 0-unstable-2024-09-11
Date: Thu, 30 Jan 2025 07:00:50 +0000
Message-ID: <372211.rc1935097514@nixpkgs.nixlore.dev>
In-Reply-To: <372211.patch.fdf6cff147a6@nixpkgs.nixlore.dev>
References: <372211@nixpkgs.nixlore.dev> <372211.patch.fdf6cff147a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372211#discussion_r1935097514
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-nautilus/package.nix b/pkgs/by-name/co/code-nautilus/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "code-nautilus";
> +    rev = "8ea0ce78f3f1f7a6af5f9e9cf93fc3e70015f61e";
> +    sha256 = "u10laS3BwUVCJYlQ6WivU7o/sFFv6cTeV+uxBEdD7oA=";
> +  };
> +
> +  buildInputs = [
> +    nautilus-python
> +    python3.pkgs.pygobject3

```suggestion
    (python3.withPackages (ps: [ ps.pygobject3 ]))
```
So we have a complete Python environment.
