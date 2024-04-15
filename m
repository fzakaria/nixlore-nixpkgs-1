From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {copier,corallium,ctt}: make copier a package, add ctt and dependencies
Date: Mon, 15 Apr 2024 15:23:01 +0000
Message-ID: <295245.rc1565976065@nixpkgs.nixlore.dev>
In-Reply-To: <295245@nixpkgs.nixlore.dev>
References: <295245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295245#discussion_r1565976065
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1782,8 +1782,6 @@ with pkgs;
>  
>    fscan = callPackage ../tools/security/fscan { };
>  
> -  copier = callPackage ../tools/misc/copier { };

This removes the attr from pkgs

Please add back:
```
copier = with python3.pkgs; toPythonApplication copier;
```

This will at least bring back the copier cli as a python application
