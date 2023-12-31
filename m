From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] termineter: init at 1.0.4
Date: Sun, 31 Dec 2023 11:09:46 +0000
Message-ID: <277125.rc1438865835@nixpkgs.nixlore.dev>
In-Reply-To: <277125.patch.41f8739089f2@nixpkgs.nixlore.dev>
References: <277125@nixpkgs.nixlore.dev> <277125.patch.41f8739089f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277125#discussion_r1438865835
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crcelk/default.nix b/pkgs/development/python-modules/crcelk/default.nix
> @@ -0,0 +1,25 @@
> +{ buildPythonPackage
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "crcelk";
> +  version = "1.3";

```suggestion
  version = "1.3";
  format = "setuptools";

  disabled = pythonOlder "3.7";
```

I suggest to limited the support to Python release which are still maintained, especially for new packages as the chance is high that nobody will test or run it against an obsolete Python release.
