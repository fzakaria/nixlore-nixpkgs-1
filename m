From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Sun, 17 Mar 2024 12:30:52 +0000
Message-ID: <295557.rc1527494857@nixpkgs.nixlore.dev>
In-Reply-To: <295557.patch.3cdd8d05f0fc@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.patch.3cdd8d05f0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1527494857
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -220,44 +259,42 @@ rec {
> [...]
>    bootstrapTools = derivation {
>      inherit (stdenv.hostPlatform) system;
>  
>      name = "bootstrap-tools";
> -    builder = "${bootstrapFiles.tools}/bin/bash";
> -
> -    # This is by necessity a near-duplicate of patch-bootstrap-tools.sh. If we refer to it directly,
> -    # we can't make any changes to it due to our testing stdenv depending on it. Think of this as the

Is this no longer the case?
