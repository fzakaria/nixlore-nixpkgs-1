From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.doubleratchet: init at 1.1.0
Date: Tue, 29 Apr 2025 07:24:03 +0000
Message-ID: <402718.rc2065686906@nixpkgs.nixlore.dev>
In-Reply-To: <402718@nixpkgs.nixlore.dev>
References: <402718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402718#discussion_r2065686906
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doubleratchet/package.nix b/pkgs/by-name/do/doubleratchet/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  python3Packages,

We should remove `python3Packages` and explicitly call every dependency, here. Example:

```nix
{
  lib,
  buildPythonPackage,
  setuptools,
  ...
}:
```
