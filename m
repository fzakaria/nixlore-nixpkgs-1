From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabby: v0.23.1 -> v0.24.0
Date: Fri, 14 Feb 2025 02:43:34 +0000
Message-ID: <381784.rc1955482302@nixpkgs.nixlore.dev>
In-Reply-To: <381784.rc1955008882@nixpkgs.nixlore.dev>
References: <381784@nixpkgs.nixlore.dev> <381784.rc1955008882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381784#discussion_r1955482302
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -181,15 +150,14 @@ rustPlatform.buildRustPackage {
>    postInstall = ''
>      # NOTE: Project contains a subproject for building llama-server
>      # But, we already have a derivation for this
> +    rm -f $out/bin/llama-server

i guess we can do that, `llama-cpp-server` is included as a workspace member under crates/llama-cpp-server in tabbyML repo. Since this configuration uses `--workspace` in the cargo build flags, it's building all workspace members, maybe we can bypass this.
