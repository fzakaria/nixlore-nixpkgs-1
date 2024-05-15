From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frr-exporter: init at 1.2.0
Date: Wed, 15 May 2024 08:33:36 +0000
Message-ID: <309442.rc1601194176@nixpkgs.nixlore.dev>
In-Reply-To: <309442.patch.5424ae8ee573@nixpkgs.nixlore.dev>
References: <309442@nixpkgs.nixlore.dev> <309442.patch.5424ae8ee573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309442#discussion_r1601194176
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-frr-exporter/package.nix b/pkgs/by-name/pr/prometheus-frr-exporter/package.nix
> @@ -0,0 +1,34 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "prometheus-frr-exporter";
> +  version = "1.2.0";

nit: https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec
```suggestion
let
  version = "1.2.0";
in
buildGoModule {
  pname = "prometheus-frr-exporter";
  inherit version;
```
