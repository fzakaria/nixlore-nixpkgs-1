From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafold3: init at 3.0.0-unstable-2024-12-20
Date: Thu, 02 Jan 2025 14:56:56 +0000
Message-ID: <370254.rc1900960300@nixpkgs.nixlore.dev>
In-Reply-To: <370254.patch.18b2cec48b38@nixpkgs.nixlore.dev>
References: <370254@nixpkgs.nixlore.dev> <370254.patch.18b2cec48b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370254#discussion_r1900960300
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alphafold3/package.nix b/pkgs/by-name/al/alphafold3/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +  hmmer,
> +}:
> +
> +let
> +  python = python3.override {
> +    self = python;
> +    packageOverrides = final: prev: {
> +      typeguard = prev.typeguard.overridePythonAttrs (oldAttrs: rec {

If this is for pinning you can relax the dependencies's requirements using `pythonRelaxDeps`
