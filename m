From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ociTools: rework OCI image building
Date: Tue, 18 Mar 2025 07:21:40 +0000
Message-ID: <390624.rc2000363763@nixpkgs.nixlore.dev>
In-Reply-To: <390624.rc1999773588@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev> <390624.rc1999773588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624#discussion_r2000363763
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/oci/default.nix b/pkgs/build-support/oci/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +      be the output of a `dockerTools.buildImage` call.
> +    - `name` (string): The name of the resulting OCI image. If not provided, the name of the
> +      Docker-style tarball will be used (with the `.tar.gz` suffix removed).
> +    - `outputFormat` (string): The format of the resulting OCI image. Must be one of:
> +      - `directory`: The output will be an OCI directory.
> +      - `tarball`: The output will be a tarball of an OCI directory.
> +  */
> +  toOCIImage =

Using `lib.mkExtendDerivation`? I'm not exactly sure which the base build helper would be in that case. But I can't say I understood that linked PR a 100% yet.
