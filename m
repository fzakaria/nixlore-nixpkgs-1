From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] analyzeMFT: init at 4.0.0
Date: Thu, 01 Aug 2024 21:14:15 +0000
Message-ID: <331325.rc1700873362@nixpkgs.nixlore.dev>
In-Reply-To: <331325.patch.7734552579fe@nixpkgs.nixlore.dev>
References: <331325@nixpkgs.nixlore.dev> <331325.patch.7734552579fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331325#discussion_r1700873362
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/analyzeMFT/default.nix b/pkgs/tools/security/analyzeMFT/default.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

To fix the CI, you should remove `rec` (but only if you don't use variables recursively, like `${version}` in the suggestion below)
