From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pros-cli: init at 3.5.5
Date: Mon, 07 Apr 2025 16:02:19 +0000
Message-ID: <396371.rc2031564164@nixpkgs.nixlore.dev>
In-Reply-To: <396371.patch.48f96713ce61@nixpkgs.nixlore.dev>
References: <396371@nixpkgs.nixlore.dev> <396371.patch.48f96713ce61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396371#discussion_r2031564164
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pros-cli/package.nix b/pkgs/by-name/pr/pros-cli/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  lib,
> +}:
> +let
> +  version = "3.5.5";
> +  pname = "pros-cli";
> +in
> +python3Packages.buildPythonApplication {
> +  inherit pname version;

having the pname in the `let in` is unnecessary
 ```suggestion
in
python3Packages.buildPythonApplication {
  inherit version;
  pname = "pros-cli";
```
