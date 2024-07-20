From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgsf: fix build with libxml2 2.13
Date: Sat, 20 Jul 2024 06:37:26 +0000
Message-ID: <328597.rc1685281334@nixpkgs.nixlore.dev>
In-Reply-To: <328597.patch.3c99873695d7@nixpkgs.nixlore.dev>
References: <328597@nixpkgs.nixlore.dev> <328597.patch.3c99873695d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328597#discussion_r1685281334
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgsf/default.nix b/pkgs/development/libraries/libgsf/default.nix
> @@ -31,6 +32,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-uSi2/pZiST07YutU8SHNoY2LifEQhohQeyaH9spyG2s=";
>    };
>  
> +  patches = [
> +    # Conditionally uses nanohttp if available. Fixes build with libxml2 2.13
> +    (fetchpatch2 {

This will break when Git backend decides to bump hash length https://github.com/NixOS/nixpkgs/issues/257446
