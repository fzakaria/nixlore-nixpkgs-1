From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlelf: init at 0.3
Date: Tue, 02 Jan 2024 10:04:17 +0000
Message-ID: <278142.rc1439301371@nixpkgs.nixlore.dev>
In-Reply-To: <278142.rc1439088374@nixpkgs.nixlore.dev>
References: <278142@nixpkgs.nixlore.dev> <278142.rc1439088374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278142#discussion_r1439301371
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sqlelf/default.nix b/pkgs/development/tools/sqlelf/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, sh
> +
> +# tests
> +, pytestCheckHook
> +, coreutils
> +}:
> +
> +buildPythonPackage rec {

Only libraries are provided in the `python3Packages` namespace. Application go into top-level, so by-name is fine. I missed the `python3Packages.callPackage` in `all-packages.nix`, which explains the original argument list. Moving to `by-name` is the correct thing to do.
