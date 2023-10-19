From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils-full: avoid pulling in bootstrap openssl
Date: Thu, 19 Oct 2023 15:46:08 +0000
Message-ID: <262082.rc1365769282@nixpkgs.nixlore.dev>
In-Reply-To: <262082.patch.584b3ba09fec@nixpkgs.nixlore.dev>
References: <262082@nixpkgs.nixlore.dev> <262082.patch.584b3ba09fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262082#discussion_r1365769282
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7239,7 +7239,11 @@ with pkgs;
> [...]
>  
>    coreutils =  callPackage ../tools/misc/coreutils { };
> -  coreutils-full = coreutils.override { minimal = false; };
> +
> +  # The coreutils above are built with dependencies from
> +  # bootstrapping. We cannot override it here, because that pulls in
> +  # openssl from the previous stage as well.
> +  coreutils-full = (callPackage ../tools/misc/coreutils { }).override { minimal = false; };

Looks good! Thank you! A minor nit: you can pass arguments right into callPackage:

```nix
coreutils-full = callPackage ../tools/misc/coreutils {
  minimal = false;
};
```
