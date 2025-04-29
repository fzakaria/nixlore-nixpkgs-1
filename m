From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.highctidh: init at 1.0.2025051200
Date: Tue, 29 Apr 2025 15:28:18 +0000
Message-ID: <402850.rc2066826015@nixpkgs.nixlore.dev>
In-Reply-To: <402850@nixpkgs.nixlore.dev>
References: <402850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402850#discussion_r2066826015
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highctidh/package.nix b/pkgs/by-name/hi/highctidh/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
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
