From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seagoat: init at 0.50.1
Date: Mon, 06 Jan 2025 15:09:27 +0000
Message-ID: <325545.rc1904270022@nixpkgs.nixlore.dev>
In-Reply-To: <325545.patch.5a2a28b60963@nixpkgs.nixlore.dev>
References: <325545@nixpkgs.nixlore.dev> <325545.patch.5a2a28b60963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325545#discussion_r1904270022
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seagoat/package.nix b/pkgs/by-name/se/seagoat/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  lib,
> +  fetchPypi,
> +  python3,
> +  python3Packages,
> +  ripgrep,
> +}:
> +
> +python3Packages.buildPythonPackage rec {

Since we mainly care about the executable rather than the modules, it makes sense to use:

```suggestion
python3Packages.buildPythonApplication rec {
```

See [nixpkgs/doc/languages-frameworks/python.section.md](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function-buildpythonapplication-function)
