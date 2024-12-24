From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] envision: add tests and missing dependencies
Date: Tue, 24 Dec 2024 15:58:51 +0000
Message-ID: <367711.rc1896845861@nixpkgs.nixlore.dev>
In-Reply-To: <367711.rc1896678827@nixpkgs.nixlore.dev>
References: <367711@nixpkgs.nixlore.dev> <367711.rc1896678827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367711#discussion_r1896845861
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envision-unwrapped/package.nix b/pkgs/by-name/en/envision-unwrapped/package.nix
> @@ -40,11 +47,19 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-J1zctfFOyu+uLpctTiAe5OWBM7nXanzQocTGs1ToUMA=";
>    };
>  
> +  patches = [
> +    ./support-headless-cli.patch

But the problem is that the changes are necessary for the tests to run, and it might take a while for the changes to get merged because upstream doesn't yet seem to understand why they're needed, despite several attempts to explain it: https://gitlab.com/gabmus/envision/-/merge_requests/99#note_2271388169. I'm not a fan of including the patch, but I've tested it fairly well and I think it's better than having the dependencies break _again_.
