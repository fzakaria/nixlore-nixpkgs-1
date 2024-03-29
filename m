From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Adding swhkd to nixpkgs and added WhenFreedom to maintainers.
Date: Fri, 29 Mar 2024 23:49:46 +0000
Message-ID: <299648.rc1544959232@nixpkgs.nixlore.dev>
In-Reply-To: <299648.patch.36d5149b8bbb@nixpkgs.nixlore.dev>
References: <299648@nixpkgs.nixlore.dev> <299648.patch.36d5149b8bbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299648#discussion_r1544959232
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,36 @@
> +{lib, rustPlatform, fetchFromGitHub, pkg-config, pkgs }:

```suggestion
{ lib
, rustPlatform
, fetchFromGitHub
, pkg-config
, systemd
, libgcc
}:
```

you should not need to import `pkgs`, arguments will be filled by callPackage.
