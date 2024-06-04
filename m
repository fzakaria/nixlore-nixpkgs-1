From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.soundcard init at 0.4.3
Date: Tue, 04 Jun 2024 22:24:47 +0000
Message-ID: <313995.rc1626666244@nixpkgs.nixlore.dev>
In-Reply-To: <313995.patch.b74c97b315b1@nixpkgs.nixlore.dev>
References: <313995@nixpkgs.nixlore.dev> <313995.patch.b74c97b315b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313995#discussion_r1626666244
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soundcard/default.nix b/pkgs/development/python-modules/soundcard/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "soundcard";
> +  version = "0.4.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "bastibe";
> +    repo = pname;

This is a bit of a nit, but nowadays it's better practice not to use `pname` for substituting occurrences of the package name.

```suggestion
    repo = "soundcard";
```
