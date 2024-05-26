From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdroidserver: unstable-2023-10-23 -> 2.2.2
Date: Sun, 26 May 2024 07:13:23 +0000
Message-ID: <314774.rc1615073593@nixpkgs.nixlore.dev>
In-Reply-To: <314774.patch.d9859c08d9ed@nixpkgs.nixlore.dev>
References: <314774@nixpkgs.nixlore.dev> <314774.patch.d9859c08d9ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314774#discussion_r1615073593
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
> @@ -82,13 +83,8 @@ buildPythonApplication rec {
> [...]
> -    (ruamel-yaml.overrideAttrs (old: {
> -      src = fetchPypi {
> -        pname = "ruamel.yaml";
> -        version = "0.17.21";
> -        hash = "sha256-i3zml6LyEnUqNcGsQURx3BbEJMlXO+SSa1b/P10jt68=";
> -      };
> -    }))
> +    ruamel-yaml

Why do you remove this override? Given that F-Droid buildserver is still running on Debian bookworm which has 0.17.21 we still need to use this version.
