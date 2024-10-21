From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnatcoll-python3: upgrade from Python 3.9 to Python 3.12
Date: Mon, 21 Oct 2024 14:01:31 +0000
Message-ID: <350003.rc1808887882@nixpkgs.nixlore.dev>
In-Reply-To: <350003.patch.6f1e7c6f158d@nixpkgs.nixlore.dev>
References: <350003@nixpkgs.nixlore.dev> <350003.patch.6f1e7c6f158d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350003#discussion_r1808887882
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatcoll/bindings.nix b/pkgs/development/ada-modules/gnatcoll/bindings.nix
> @@ -42,6 +43,24 @@ stdenv.mkDerivation rec {
>      sha256 = "00aakpmr67r72l1h3jpkaw83p1a2mjjvfk635yy5c1nss3ji1qjm";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      # Add minimal support for Python 3.11
> +      url = "https://github.com/AdaCore/gnatcoll-bindings/commit/cd650de5.patch";

We need to use full commit hashes here since these URLs could become ambiguous later. Similarly, GitHub patches mention commit hashes that are dynamically sized based on repository contents and unfortunately even `fetchpatch2` fails to strip them out, so please also append `?full_index=1` to get it to stop abbreviating them. The hashes will need updating for these changes.
