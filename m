From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squirreldisk: init at 0.3.4
Date: Sat, 24 Feb 2024 21:20:26 +0000
Message-ID: <291002.rc1501699552@nixpkgs.nixlore.dev>
In-Reply-To: <291002.patch.90115aa3885f@nixpkgs.nixlore.dev>
References: <291002@nixpkgs.nixlore.dev> <291002.patch.90115aa3885f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291002#discussion_r1501699552
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squirreldisk/package.nix b/pkgs/by-name/sq/squirreldisk/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  pname = "squirreldisk";
> +  version = "0.3.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "adileo";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-As2nvc68knjeLPuX0QLBoybj8vuvkpS5Vr+7U7E5CjA=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
