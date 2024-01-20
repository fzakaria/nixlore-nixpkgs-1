From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fast-ssh: fix build issue due to ambiguous trait impls
Date: Sat, 20 Jan 2024 08:07:46 +0000
Message-ID: <276406.rc1460290382@nixpkgs.nixlore.dev>
In-Reply-To: <276406.patch.5fc2b855c16d@nixpkgs.nixlore.dev>
References: <276406@nixpkgs.nixlore.dev> <276406.patch.5fc2b855c16d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276406#discussion_r1460290382
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/fast-ssh/default.nix b/pkgs/tools/networking/fast-ssh/default.nix
> @@ -18,6 +18,11 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "sha256-sIQNoH3UWX3SwCFCPZEREIFR7C28ml4oGsrq6wuOAT0=";
>  
> +  patches = [
> +    # Can be removed as soon as this is is merged: https://github.com/Julien-R44/fast-ssh/pull/22
> +    ./fix-ambiguous-as_ref.patch

can use fetchpatch here with your commit:
https://github.com/Julien-R44/fast-ssh/commit/c082a64a4b412380b2ab145c24161fdaa26175db.patch

but i don't know any rust so will not be able to push this PR any further.
