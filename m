From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: Fix withSecure regression
Date: Sun, 03 Nov 2024 09:59:33 +0000
Message-ID: <352298.c2453366559@nixpkgs.nixlore.dev>
In-Reply-To: <352298@nixpkgs.nixlore.dev>
References: <352298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352298#issuecomment-2453366559
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use fetchpatch to fetch the patch, and pass it the file you want to patch in `includes`, which will filter out all others.

Something like:
```nix
patches = [
  (fetchpatch {
    url = "...";
    hash = "...";
    includes = [
      "configure.ac"
    ];
  })
}
```
