From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.2_3: 2.3.16 -> 2.3.17
Date: Sun, 19 Nov 2023 23:03:16 +0000
Message-ID: <265924.rc1398513303@nixpkgs.nixlore.dev>
In-Reply-To: <265924.patch.94a5cfaae6ef@nixpkgs.nixlore.dev>
References: <265924@nixpkgs.nixlore.dev> <265924.patch.94a5cfaae6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265924#discussion_r1398513303
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -86,13 +92,17 @@ self = stdenv.mkDerivation {
> [...]
> -  ] ++ lib.optionals atLeast24 [
>      autoconf-archive
>      autoreconfHook
>      bison
>      flex
>      jq
> -  ] ++ lib.optionals (atLeast24 && enableDocumentation) [
> +  ] ++ lib.optionals (enableDocumentation && version == "2.3.17") [

`!atLeast24`?
