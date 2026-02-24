From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bt-dualboot: init at 1.0.1
Date: Tue, 24 Feb 2026 03:36:56 +0000
Message-ID: <404468.rc2844308511@nixpkgs.nixlore.dev>
In-Reply-To: <404468.patch.fc75eedbc977@nixpkgs.nixlore.dev>
References: <404468@nixpkgs.nixlore.dev> <404468.patch.fc75eedbc977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404468#discussion_r2844308511
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/bt-dualboot/package.nix b/pkgs/by-name/bt/bt-dualboot/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  fetchPypi,
> +  lib,
> +  python3Packages,
> +  runCommand,
> +  versionCheckHook,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

nitpick. `finalAttrs` pattern is prefered, see https://github.com/NixOS/nixpkgs/issues/315337

```suggestion
python3Packages.buildPythonApplication (finalAttrs: {
```
