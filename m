From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pretty-php: init at 0.4.92
Date: Thu, 13 Mar 2025 09:02:08 +0000
Message-ID: <389375.rc1993065081@nixpkgs.nixlore.dev>
In-Reply-To: <389375.rc1993050283@nixpkgs.nixlore.dev>
References: <389375@nixpkgs.nixlore.dev> <389375.rc1993050283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389375#discussion_r1993065081
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pretty-php/package.nix b/pkgs/by-name/pr/pretty-php/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  vendorHash = "sha256-V1oqMnDJgWujQXJJqyc2cvEvBbFv+KdXjXfb+sxs8/8=";
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +      command = "HOME=$TMPDIR pretty-php --version";
> +    };

adding script isn't needed as it's already done by `buildComposerProject2` https://github.com/NixOS/nixpkgs/blob/9a151383e21aa90de05d246e3c9e6587e0f36ecc/pkgs/build-support/php/builders/v2/build-composer-project.nix#L108
