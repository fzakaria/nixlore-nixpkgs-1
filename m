From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Wed, 05 Mar 2025 17:37:29 +0000
Message-ID: <381224.rc1981876798@nixpkgs.nixlore.dev>
In-Reply-To: <381224.rc1976260520@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev> <381224.rc1976260520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#discussion_r1981876798
X-GitHub-Login: MrQubo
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

Well, throw would also result in an error. It's only a matter of whether the current error is descriptive enough. As @malte-v pointed out, this can error only if someone were to override `meta.platforms`. And the error is something like `attribute "x86_64-darwin" missing`, I think it's descriptive enough.
