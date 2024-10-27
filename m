From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix the FindCURL module
Date: Sun, 27 Oct 2024 13:06:49 +0000
Message-ID: <351573.c2440009000@nixpkgs.nixlore.dev>
In-Reply-To: <351573@nixpkgs.nixlore.dev>
References: <351573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351573#issuecomment-2440009000
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I wrote in the description:

> I tested this patch by creating a `cmakeWithPatch` attribute and used that to build `pkgsStatic.google-cloud-cpp`.

Essentially, you comment out the entry in `patches` and do
```
  cmakeWithPatch = cmake.overrideAttrs (orig: {
    patches = orig.patches ++ [ ../by-name/cm/cmake/008-FindCURL-Add-more-target-properties-from-pkg-config.diff];
  });
```
Then you sprinkle that over a few attributes that you suspect might be volatile to the patch.
