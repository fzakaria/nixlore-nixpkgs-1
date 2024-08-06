From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.{torch,torch-bin}: 2.3.1 -> 2.4.0
Date: Tue, 06 Aug 2024 06:30:46 +0000
Message-ID: <329836.rc1704980086@nixpkgs.nixlore.dev>
In-Reply-To: <329836.rc1694786944@nixpkgs.nixlore.dev>
References: <329836@nixpkgs.nixlore.dev> <329836.rc1694786944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329836#discussion_r1704980086
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix

The CPU build works if I replace the `cmake build` invocation with:

```
${cmake}/bin/cmake -DPYTHON_LIB_REL_PATH=$out/${python.sitePackages} build
```
(Should probably be in `cmakeFlags`.)
