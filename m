From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Sun, 02 Mar 2025 17:49:40 +0000
Message-ID: <381224.rc1976680797@nixpkgs.nixlore.dev>
In-Reply-To: <381224.rc1976260520@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev> <381224.rc1976260520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#discussion_r1976680797
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs-appliance-debian/package.nix b/pkgs/by-name/li/libguestfs-appliance-debian/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  debianSnapshot = "20250227T210548Z";
> +
> +  debianArch =
> +    {
> +      "x86_64-linux" = "amd64";
> +      "aarch64-linux" = "arm64";
> +    }
> +    .${stdenvNoCC.hostPlatform.system};

Isn't that OK since `meta.platforms` is restricted to these two? When trying to build for a different architecture I get the expected "unsupported system" error.
