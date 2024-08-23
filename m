From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Fri, 23 Aug 2024 19:26:44 +0000
Message-ID: <336824.rc1729426533@nixpkgs.nixlore.dev>
In-Reply-To: <336824.rc1729397084@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.rc1729397084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1729426533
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

I specifically chose the version of `avalonia` used by `nexusmods-app`, and it's pinned to 7.0.1xx.  Newer versions are on 8 I believe.

I'll do some experimenting with newer versions, but I don't think it's a worse situation than pulling the binary blob, which was also built with the EOL sdk.
