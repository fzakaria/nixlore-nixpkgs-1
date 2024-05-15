From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datatrove: init at 0.2.0
Date: Wed, 15 May 2024 08:04:56 +0000
Message-ID: <311867.rc1601153161@nixpkgs.nixlore.dev>
In-Reply-To: <311867.patch.cbf635795d2c@nixpkgs.nixlore.dev>
References: <311867@nixpkgs.nixlore.dev> <311867.patch.cbf635795d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311867#discussion_r1601153161
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/datatrove/package.nix b/pkgs/by-name/da/datatrove/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  python3Packages,
> +}:
> +python3Packages.buildPythonPackage rec {
> +  pname = "datatrove";
> +  version = "0.2.0";

https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec
```suggestion
let
  version = "0.2.0";
in
python3Packages.buildPythonPackage {
  pname = "datatrove";
  inherit version;
```
