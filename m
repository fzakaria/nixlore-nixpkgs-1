From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.spsdk: 2.2.1 -> 2.4.0
Date: Thu, 28 Nov 2024 07:24:35 +0000
Message-ID: <359513.rc1861631950@nixpkgs.nixlore.dev>
In-Reply-To: <359513.rc1860902393@nixpkgs.nixlore.dev>
References: <359513@nixpkgs.nixlore.dev> <359513.rc1860902393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359513#discussion_r1861631950
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libuuu/default.nix b/pkgs/development/python-modules/libuuu/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  meta = {
> +    description = "A python wraper for libuuu";
> +    homepage = "https://pypi.org/project/libuuu/";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    badPlatforms = [
> +      # The pypi archive does not contain the pre-built library for these platforms

I checked and I think that it should belong in the main `uuu` package.
The issue is that the shared libraries are not built currently.
I tried uncommenting [this line](https://github.com/nxp-imx/mfgtools/blob/6c2141e3e820c5a487482adcde5cf66266c07656/libuuu/CMakeLists.txt#L70) in `libuuu`'s `CMakeLists.txt` but got a build error.
I don't have much more time to spend on this unfortunately.

@SuperSandro2000 would you be fine if we go with the pre-built approach ?
