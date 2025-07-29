From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.plover-lapwing-aio: init at 1.3.4
Date: Tue, 29 Jul 2025 22:43:41 +0000
Message-ID: <347354.rc2241159620@nixpkgs.nixlore.dev>
In-Reply-To: <347354.patch.77bd8f9cb0c9@nixpkgs.nixlore.dev>
References: <347354@nixpkgs.nixlore.dev> <347354.patch.77bd8f9cb0c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347354#discussion_r2241159620
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plover-dict-commands/default.nix b/pkgs/development/python-modules/plover-dict-commands/default.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  fetchPypi,
> +  python3Packages,

```suggestion
  buildPythonPackage,
```

`python-modules` uses `python3xx.callPackage`. So you should not be passing in `python3Packages` as an arg. Just pass in the python attributes directly.
