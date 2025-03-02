From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: fix build for unstable branch
Date: Sun, 02 Mar 2025 13:07:05 +0000
Message-ID: <383071.rc1976623545@nixpkgs.nixlore.dev>
In-Reply-To: <383071.rc1976492217@nixpkgs.nixlore.dev>
References: <383071@nixpkgs.nixlore.dev> <383071.rc1976492217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383071#discussion_r1976623545
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -18,39 +23,191 @@
> [...]
> +  # override the ITK version with OTB version
> +  # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/SuperBuild/CMake/External_itk.cmake?ref_type=heads#L145
> +  otb-itk = (itk.override { enableRtk = false; }).overrideAttrs (oldArgs: {
> +    version = itkVersion;
> +    src = fetchFromGitHub {
> +      owner = "InsightSoftwareConsortium";
> +      repo = "ITK";
> +      rev = "v5.3.0";

Thanks @GaetanLepage !

I think I missed to change this. However I have also updated it to use the variable `itkVersion` , which was already declared.
