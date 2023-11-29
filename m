From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teeworlds: fix build on Darwin
Date: Wed, 29 Nov 2023 19:44:23 +0000
Message-ID: <270905.rc1409787947@nixpkgs.nixlore.dev>
In-Reply-To: <270905.patch.db5b38723e8a@nixpkgs.nixlore.dev>
References: <270905@nixpkgs.nixlore.dev> <270905.patch.db5b38723e8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270905#discussion_r1409787947
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/teeworlds/default.nix b/pkgs/games/teeworlds/default.nix
> @@ -45,17 +52,16 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      python3 lua5_3 zlib
> +    wavpack
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    Cocoa

If this dependency isn't needed for the server it should be put in the `lib.optionals buildClient` list.

edit: did not read the commit message, looks good
