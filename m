From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nfd
Date: Sat, 01 Feb 2025 10:40:43 +0000
Message-ID: <378280.c2628898535@nixpkgs.nixlore.dev>
In-Reply-To: <378280@nixpkgs.nixlore.dev>
References: <378280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378280#issuecomment-2628898535
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After many many hours of compilation, I found that the commit that introduced the regression is f7b4d46f4829290b1407c5f5055047c7f3d94047
```
f7b4d46f4829290b1407c5f5055047c7f3d94047 is the first bad commit
commit f7b4d46f4829290b1407c5f5055047c7f3d94047
Author: Sefa Eyeoglu <contact@scrumplex.net>
Date:   Wed Dec 11 09:02:08 2024 +0100

    curl: 8.11.0 -> 8.11.1
    
    Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>

 .../cu/curlMinimal/fix-netrc-regression-2.patch    |  31 ---
 .../cu/curlMinimal/fix-netrc-regression.patch      | 217 ---------------------
 pkgs/by-name/cu/curlMinimal/package.nix            |  16 +-
 3 files changed, 2 insertions(+), 262 deletions(-)
 delete mode 100644 pkgs/by-name/cu/curlMinimal/fix-netrc-regression-2.patch
 delete mode 100644 pkgs/by-name/cu/curlMinimal/fix-netrc-regression.patch
bisect found first bad commit
```
