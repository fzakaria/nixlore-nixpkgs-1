From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pendulum: 3.0.0 -> 3.1.0
Date: Tue, 10 Jun 2025 13:47:53 +0000
Message-ID: <415546.rc2137956858@nixpkgs.nixlore.dev>
In-Reply-To: <415546.patch.f07c74d32c47@nixpkgs.nixlore.dev>
References: <415546@nixpkgs.nixlore.dev> <415546.patch.f07c74d32c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415546#discussion_r2137956858
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pendulum/default.nix b/pkgs/development/python-modules/pendulum/default.nix
> @@ -27,41 +25,25 @@
>  
>  buildPythonPackage rec {
>    pname = "pendulum";
> -  version = "3.0.0";
> +  version = "3.1.0";
>    pyproject = true;
>  
> +  disabled = pythonOlder "3.9";

Upstream only just added Py3.13 support, while 3.14 is in nixpkgs
```suggestion
  disabled = pythonOlder "3.13" -> pythonOlder "3.9";
```
