From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.paramiko: 3.4.1 -> 3.5.0
Date: Mon, 23 Sep 2024 09:04:48 +0000
Message-ID: <343916.rc1771019538@nixpkgs.nixlore.dev>
In-Reply-To: <343916.patch.13b28dc48716@nixpkgs.nixlore.dev>
References: <343916@nixpkgs.nixlore.dev> <343916.patch.13b28dc48716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343916#discussion_r1771019538
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
> @@ -18,12 +18,12 @@
>  
>  buildPythonPackage rec {

Could you remove the `rec` keyword? (ref: https://nix.dev/guides/best-practices#recursive-attribute-set-rec)
You can define following to remove it.

```suggestion
let
  pname = "paramiko";
  version = "3.5.0";
in
buildPythonPackage {
```
