From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yeahconsole: fix platforms, modernize
Date: Wed, 07 May 2025 20:33:27 +0000
Message-ID: <404539.rc2078450396@nixpkgs.nixlore.dev>
In-Reply-To: <404539.patch.3533cf2e4f25@nixpkgs.nixlore.dev>
References: <404539@nixpkgs.nixlore.dev> <404539.patch.3533cf2e4f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404539#discussion_r2078450396
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yeahconsole/package.nix b/pkgs/by-name/ye/yeahconsole/package.nix
> @@ -31,6 +31,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/jceb/yeahconsole";
>      license = lib.licenses.gpl2Only;
>      maintainers = with lib.maintainers; [ jceb ];
> -    platforms = lib.platforms.all;
> +    platforms = lib.platforms.linux;

Is there something the fundamentally prevents this running on BSD? If not, it's probably more appropriate to instead just mark it as `broken` on darwin (darwin can hypothetically run X of course)
