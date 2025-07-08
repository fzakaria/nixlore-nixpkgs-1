From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaf: add shell completions
Date: Tue, 08 Jul 2025 22:09:10 +0000
Message-ID: <423556.rc2193519141@nixpkgs.nixlore.dev>
In-Reply-To: <423556.patch.0dd1faf8e12a@nixpkgs.nixlore.dev>
References: <423556@nixpkgs.nixlore.dev> <423556.patch.0dd1faf8e12a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423556#discussion_r2193519141
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaf/package.nix b/pkgs/by-name/ka/kaf/package.nix
> @@ -20,6 +21,13 @@ buildGoModule rec {
>    # Many tests require a running Kafka instance
>    doCheck = false;
>  
> +  postInstall = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

The other way around (i.e. drop the `!`) - we should only try to run the `kaf` binary if we can execute it.
