From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.psrpcore: marks as broken on darwin
Date: Wed, 22 May 2024 12:06:57 +0000
Message-ID: <313633.rc1609831901@nixpkgs.nixlore.dev>
In-Reply-To: <313633.patch.710b4eab6672@nixpkgs.nixlore.dev>
References: <313633@nixpkgs.nixlore.dev> <313633.patch.710b4eab6672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313633#discussion_r1609831901
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psrpcore/default.nix b/pkgs/development/python-modules/psrpcore/default.nix
> @@ -42,5 +42,6 @@ buildPythonPackage rec {
>      changelog = "https://github.com/jborean93/psrpcore/blob/v${version}/CHANGELOG.md";
>      license = licenses.mit;
>      maintainers = with maintainers; [ fab ];
> +    platforms = platforms.linux;

```suggestion
    broken = stdenv.isDarwin;
```

with `stdenv` added to arguments. The package actually worked in April: https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.psrpcore.aarch64-darwin
