From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chatterino7: init at 7.5.1
Date: Tue, 19 Nov 2024 07:24:45 +0000
Message-ID: <345298.rc1847768331@nixpkgs.nixlore.dev>
In-Reply-To: <345298.patch.27086b1617e7@nixpkgs.nixlore.dev>
References: <345298@nixpkgs.nixlore.dev> <345298.patch.27086b1617e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345298#discussion_r1847768331
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
> @@ -1,49 +1,130 @@
> [...]
> +  qt6,
> +  boost,
> +  openssl,
> +  libsecret,
> +  darwin,
> +}:
> +let
> +  stdenv' = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;

```suggestion
  stdenv' = if stdenv.hostPlatform.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
```
