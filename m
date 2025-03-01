From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-sn76489: init at 1.1.0
Date: Sat, 01 Mar 2025 14:17:51 +0000
Message-ID: <376530.rc1976427984@nixpkgs.nixlore.dev>
In-Reply-To: <376530.patch.2716d54694d4@nixpkgs.nixlore.dev>
References: <376530@nixpkgs.nixlore.dev> <376530.patch.2716d54694d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376530#discussion_r1976427984
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +
> +  cmakeBuildType = "Release";
> +
> +  strictDeps = true;
> +
> +  preBuild = ''
> +    # build takes 10 years without this set
> +    HOME=(mktemp -d)

Could also use `writableTmpDirAsHomeHook`, at the moment it is somewhat misleading (would need to be `$(mktemp -d)` to work)
