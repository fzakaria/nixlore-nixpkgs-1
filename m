From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencord: include `package.json` checked by Vesktop
Date: Sun, 27 Apr 2025 09:47:00 +0000
Message-ID: <402225.rc2062579060@nixpkgs.nixlore.dev>
In-Reply-To: <402225.patch.3e759afd5bff@nixpkgs.nixlore.dev>
References: <402225@nixpkgs.nixlore.dev> <402225.patch.3e759afd5bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402225#discussion_r2062579060
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
> @@ -66,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
>    installPhase = ''
>      runHook preInstall
>  
> +    cp package.json $out # Presence is checked by Vesktop.

`$out` does not exist at this point, so this cp will write package.json at `$out`, not `$out/package.json`.

An easy solution is to swap the two `cp` calls here
