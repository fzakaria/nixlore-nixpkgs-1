From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrord: init at 3.125.0
Date: Tue, 29 Oct 2024 09:00:09 +0000
Message-ID: <349722.rc1820382342@nixpkgs.nixlore.dev>
In-Reply-To: <349722.rc1820174287@nixpkgs.nixlore.dev>
References: <349722@nixpkgs.nixlore.dev> <349722.rc1820174287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349722#discussion_r1820382342
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mirrord-bin/package.nix b/pkgs/by-name/mi/mirrord-bin/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  testers,
> +  mirrord-bin,
> +}:
> +
> +let
> +  manifest = lib.importJSON ./manifest.json;
> +in
> +stdenv.mkDerivation (finalAttrs: {

Although I don't know the specific reason, stdenv is required here. See `buildInputs`.
