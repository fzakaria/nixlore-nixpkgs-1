From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fast-ssh: fix build issue due to ambiguous trait impls
Date: Sat, 20 Jan 2024 16:47:41 +0000
Message-ID: <276406.rc1460542395@nixpkgs.nixlore.dev>
In-Reply-To: <276406.rc1460290382@nixpkgs.nixlore.dev>
References: <276406@nixpkgs.nixlore.dev> <276406.rc1460290382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276406#discussion_r1460542395
X-GitHub-Login: mfrischknecht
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

I didn't find it while having a quick look through my PRs here, so it was likely an offline discussion during the last ZurichZHF. Given that it's also not unlikely that I didn't understand the entire argument :)

But that "my" commit will remain accessible through the upstream repo regardless of what happens to the PR is good to know, thanks! I'll amend the commit accordingly.
