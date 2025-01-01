From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-leap: Backport fix for crash on qt6.8
Date: Wed, 01 Jan 2025 16:33:22 +0000
Message-ID: <368841.rc1900428658@nixpkgs.nixlore.dev>
In-Reply-To: <368841.rc1900383472@nixpkgs.nixlore.dev>
References: <368841@nixpkgs.nixlore.dev> <368841.rc1900383472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368841#discussion_r1900428658
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -64,6 +65,14 @@ stdenv.mkDerivation rec {
>        libportal
>      ];
>  
> +  patches = [
> +    (fetchpatch2 {
> +      # Upstream fix for crash on qt6.8 https://github.com/input-leap/input-leap/issues/2067
> +      url = "https://github.com/input-leap/input-leap/commit/2641bc502e16b1fb7372b43e94d4b894cbc71279.patch";
> +      hash = "sha256-QJtJ7USyc7FoVKSAOb0mlyqvxrGC6MPXvtyxpiyDAu8=";

No, the hash would change when the number of commits in the repository grows. If you don't add full_index=1 the patch file contains a shortened commit hash.
