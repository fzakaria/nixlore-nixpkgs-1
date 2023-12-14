From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-agent: move runtime dependencies to `pkgs.waagent`
Date: Thu, 14 Dec 2023 13:16:04 +0000
Message-ID: <269516.rc1426705795@nixpkgs.nixlore.dev>
In-Reply-To: <269516.rc1411068558@nixpkgs.nixlore.dev>
References: <269516@nixpkgs.nixlore.dev> <269516.rc1411068558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269516#discussion_r1426705795
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/waagent/default.nix b/pkgs/applications/networking/cluster/waagent/default.nix
> @@ -10,33 +10,47 @@
> [...]
> +  bash,
> +  lsof,
> +  writeShellApplication,
>  }:
>  
>  let
> -  inherit (lib) makeBinPath;
> +  walinuxagent = python39.pkgs.buildPythonPackage rec {

There's no need for a separate writeShellApplication derivation, and turns out, wrapping the binary isn't needed at all. See https://github.com/NixOS/nixpkgs/pull/274220.
