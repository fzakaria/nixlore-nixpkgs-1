From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lakectl
Date: Thu, 26 Sep 2024 06:23:28 +0000
Message-ID: <289408.c2376037119@nixpkgs.nixlore.dev>
In-Reply-To: <289408@nixpkgs.nixlore.dev>
References: <289408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289408#issuecomment-2376037119
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @lunik1 !

Thanks for the example. I think only part missing in your example is `proxyVendor = true;`.  I tried to build it based on latest version and it works fine for me.

Working example:
```
{
  lib,
  pkgs,
  buildGoModule,
  fetchFromGithub,
  ...
}:
  buildGoModule rec {
    pname = "lakectl";
    version = "1.35.0";

    src = pkgs.fetchFromGitHub {
      owner = "treeverse";
      repo = "lakeFS";
      rev = "v${version}";
      hash = "sha256-iwp+V58+kZB7k5d5qQFn3andIsBVIzK9622By3diyNM=";
    };

    subPackages = ["cmd/${pname}"];
    proxyVendor = true;
    vendorHash = "sha256-IoGc11YrOLEWL+pqG/K/BCoeuK5XmsWB6TdZ9JuMHiY=";
    ldflags = ["-X github.com/treeverse/lakefs/pkg/version.Version=${version}"];
    preBuild = ''
        go generate ./pkg/api/apigen ./pkg/auth
    '';
    meta = with lib; {
      description = "Command line tool for LakeFS";
      homepage = "https://docs.lakefs.io/reference/cli.html";
    };
  }
```
