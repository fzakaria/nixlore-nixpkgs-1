From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dangerzone: init at 0.9.1
Date: Sat, 10 May 2025 16:01:33 +0000
Message-ID: <405920.rc2083227710@nixpkgs.nixlore.dev>
In-Reply-To: <405920.patch.45f95df711b8@nixpkgs.nixlore.dev>
References: <405920@nixpkgs.nixlore.dev> <405920.patch.45f95df711b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405920#discussion_r2083227710
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dangerzone/package.nix b/pkgs/by-name/da/dangerzone/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +let
> +  version = "0.9.0";
> +  # note: the container SHA256 hashes are taken directly from upstream
> +  container =
> +    if stdenv.hostPlatform.isx86 then
> +      fetchurl {
> +        url = "https://github.com/freedomofpress/dangerzone/releases/download/v0.9.0/container-0.9.0-i686.tar";
> +        sha256 = "54ee61de9b282ac78a41697ad1ee6806394fbfb9c4df1da45f673da544328e55";

I carefully _didn't_ convert to SRI format in order to make it easier to verify these hashes against the [hashes provided by upstream](https://github.com/freedomofpress/dangerzone/releases/download/v0.9.0/checksums-0.9.0.txt).
