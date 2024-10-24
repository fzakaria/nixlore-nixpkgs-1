From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thumbsup: init at 2.18.0
Date: Thu, 24 Oct 2024 08:13:46 +0000
Message-ID: <289590.rc1814497354@nixpkgs.nixlore.dev>
In-Reply-To: <289590.patch.5280ba7b4af7@nixpkgs.nixlore.dev>
References: <289590@nixpkgs.nixlore.dev> <289590.patch.5280ba7b4af7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289590#discussion_r1814497354
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thumbsup/package.nix b/pkgs/by-name/th/thumbsup/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  npmDepsHash = "sha256-dyA0cmO6yCn5ZFhTEQXTuQyr8UrrW6WasrA9kqqUlC8=";
> +
> +  buildInputs = [
> +    nodejs
> +    imagemagick
> +    graphicsmagick
> +    exiftool
> +  ];

This will not make the tools available at runtime. You need to use `makeWrapper` for that.
