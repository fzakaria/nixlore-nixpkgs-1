From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easytier: init at 1.2.3
Date: Thu, 05 Sep 2024 03:07:01 +0000
Message-ID: <339616.rc1744742373@nixpkgs.nixlore.dev>
In-Reply-To: <339616.patch.c65e2f7d280c@nixpkgs.nixlore.dev>
References: <339616@nixpkgs.nixlore.dev> <339616.patch.c65e2f7d280c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339616#discussion_r1744742373
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildNoDefaultFeatures = stdenv.isMips;
> +  buildFeatures = lib.optional stdenv.isMips [ "mips" ] ++ lib.optional withQuic [ "quic" ];
> +
> +  doCheck = false; # tests failed due to heavy rely on network
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/EasyTier/EasyTier";
> +    description = "Simple, decentralized mesh VPN with WireGuard support.";

```suggestion
    description = "Simple, decentralized mesh VPN with WireGuard support";
```
