From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] komac: format, refactor and add version check hook
Date: Wed, 16 Oct 2024 01:34:34 +0000
Message-ID: <348876.rc1802213176@nixpkgs.nixlore.dev>
In-Reply-To: <348876.patch.d1893e8cde1c@nixpkgs.nixlore.dev>
References: <348876@nixpkgs.nixlore.dev> <348876.patch.d1893e8cde1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348876#discussion_r1802213176
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -29,34 +32,47 @@ rustPlatform.buildRustPackage {
> [...]
> +    tests.version = testers.testVersion {
> +      inherit version;
> +
> +      package = komac;
> +      command = "komac --version";
> +    };
> +
> +    updateScript = nix-update-script { };

We got a updating PR as https://github.com/NixOS/nixpkgs/pull/338627.

Why do we need to add this line?
