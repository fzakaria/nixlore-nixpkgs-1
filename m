From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.migraphx: override oneDNN
Date: Mon, 16 Jun 2025 07:00:51 +0000
Message-ID: <416821.rc2149187195@nixpkgs.nixlore.dev>
In-Reply-To: <416821.patch.f596809779fa@nixpkgs.nixlore.dev>
References: <416821@nixpkgs.nixlore.dev> <416821.patch.f596809779fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416821#discussion_r2149187195
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oneDNN_2/package.nix b/pkgs/by-name/on/oneDNN_2/package.nix
> @@ -1,53 +0,0 @@
> -{

Maybe leave oneDNN_2 package but like this?
```
{ oneDNN }:
oneDNN.overrideAttrs rec {
  version = "2.7.5";
  src = fetchFromGitHub {
    owner = "oneapi-src";
    repo = "oneDNN";
    tag = "v${version}";
    hash = "sha256-oMPBORAdL2rk2ewyUrInYVHYBRvuvNX4p4rwykO3Rhs=";
  };
}
```
