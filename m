From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: fix build for unstable branch
Date: Sat, 01 Mar 2025 21:11:56 +0000
Message-ID: <383071.rc1976492217@nixpkgs.nixlore.dev>
In-Reply-To: <383071.patch.ed7f817ad0f3@nixpkgs.nixlore.dev>
References: <383071@nixpkgs.nixlore.dev> <383071.patch.ed7f817ad0f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383071#discussion_r1976492217
X-GitHub-Login: GaetanLepage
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

```suggestion
      tag = "v5.3.0";
```
