From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fast-ssh: fix build issue due to ambiguous trait impls
Date: Sat, 20 Jan 2024 13:07:57 +0000
Message-ID: <276406.rc1460431099@nixpkgs.nixlore.dev>
In-Reply-To: <276406.rc1460290382@nixpkgs.nixlore.dev>
References: <276406@nixpkgs.nixlore.dev> <276406.rc1460290382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276406#discussion_r1460431099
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

@a-n-n-a-l-e-e I could; is that okay?

I've been told elsewhere that adding `fetchpatch` statements for commits of open upstream PRs is not desirable since they could still disappear. For my own mental model: Is this different because I opened the PR myself?
