From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Sat, 24 Aug 2024 00:45:59 +0000
Message-ID: <336824.rc1729634695@nixpkgs.nixlore.dev>
In-Reply-To: <336824.rc1729397084@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.rc1729397084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1729634695
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +      makeEmptyNupkgInPackages = true;
> +
> +      buildInputs = [
> +        (
> +          with dotnetCorePackages;
> +          combinePackages [
> +            sdk_6_0
> +            sdk_7_0_1xx

I _hope_ that we won't have to do any more than package multiple major versions of packages.

For example, right now I see things in nixpkgs using avalonia:

- 0.10.12
- 0.10.13
- 0.10.15
- 0.10.18
- 11.0.4
- 11.0.5
- 11.0.9
- 11.0.10
- 11.0.11

So maybe we'd get away with just `avalonia_11`, until 12 exists?  0.10 could probably stay as binary.  Some work will probably still have to be done to relax version constraints and ensure we're prioritising packages from nixpkgs.

Another good example is newtonsoft.json.  To support all major versions currently used in nixpkgs, we'd need `newtonsoft-json_9`, `_10`, `_11`, `_12`, and `_13`.
