From: "tale" <tale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Wed, 26 Nov 2025 20:55:48 +0000
Message-ID: <398667.rc2566471125@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2564082389@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2564082389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2566471125
X-GitHub-Login: tale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headplane/package.nix b/pkgs/by-name/he/headplane/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  pname = "headplane";
> +  # Note, if you are upgrading this, you should upgrade headplane-agent at the same time
> +  version = "0.6.1";
> +  pnpmDepsHash =
> +    if stdenv.hostPlatform.isDarwin then
> +      "sha256-H06zDYElXXiZepqxH/uCdePW6jB6VjiAX7bXnVjxwq0="
> +    else
> +      "sha256-KyUcaR2Lvu5kT8arr4ZO8rCa5HWXTqmk8C7P8WoYK+c=";

For context, this is most likely due to `@libsql/client`, I think there might be a way to get PNPM to install both platforms as part of its node modules, but not sure about the way to approach it.
