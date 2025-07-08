From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rcon: init at 2.4.9
Date: Tue, 08 Jul 2025 04:27:37 +0000
Message-ID: <423385.rc2191447251@nixpkgs.nixlore.dev>
In-Reply-To: <423385.patch.8f44366127a8@nixpkgs.nixlore.dev>
References: <423385@nixpkgs.nixlore.dev> <423385.patch.8f44366127a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423385#discussion_r2191447251
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rcon/default.nix b/pkgs/development/python-modules/rcon/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "2.4.9";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.10";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    extension = "tar.gz";

```suggestion
```
The tarballs are already in a format unpackable by `stdenv`, no need to specify it
