From: "99jte" <99jte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix khelpcenter manpages
Date: Mon, 24 Mar 2025 22:12:24 +0000
Message-ID: <389602.rc2010994016@nixpkgs.nixlore.dev>
In-Reply-To: <389602.rc2008673630@nixpkgs.nixlore.dev>
References: <389602@nixpkgs.nixlore.dev> <389602.rc2008673630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389602#discussion_r2010994016
X-GitHub-Login: 99jte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/khelpcenter/default.nix b/pkgs/kde/gear/khelpcenter/default.nix
> @@ -1,14 +1,29 @@
> [...]
>  }:
>  mkKdeDerivation {
>    pname = "khelpcenter";
>  
>    extraBuildInputs = [
>      qtwebengine
>      xapian
> +    python3

It runs automatically as-is.
```
> git checkout master
> nix-build -A kdePackages.khelpcenter
> head -n 1 result/libexec/.khc_mansearch.py-wrapped
#!/bin/env python3
> git checkout fix-khelpcenter
> nix-build -A kdePackages.khelpcenter
> head -n 1 result/libexec/.khc_mansearch.py-wrapped
#!/nix/store/wz0j2zi02rvnjiz37nn28h3gfdq61svz-python3-3.12.9/bin/python3
```
As I understand it, this behavior is reliable?
