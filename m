From: "MXfive" <MXfive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: add shell completions
Date: Mon, 14 Jul 2025 11:53:03 +0000
Message-ID: <424987.rc2204710842@nixpkgs.nixlore.dev>
In-Reply-To: <424987.rc2204237616@nixpkgs.nixlore.dev>
References: <424987@nixpkgs.nixlore.dev> <424987.rc2204237616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424987#discussion_r2204710842
X-GitHub-Login: MXfive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -147,6 +147,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      mkdir -p $out/bin
>      install -Dm755 opencode $out/bin/opencode
>  
> +    ${lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''

Nice, much cleaner.
