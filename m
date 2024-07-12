From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add withSsh flag and defaultEditor parameter
Date: Fri, 12 Jul 2024 19:00:58 +0000
Message-ID: <322600.c2226194555@nixpkgs.nixlore.dev>
In-Reply-To: <322600@nixpkgs.nixlore.dev>
References: <322600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322600#issuecomment-2226194555
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant I was able to successfully build got 0.101 (#326598) on `x86_64-darwin` using `darwin.apple_sdk_11_0.callPackage` 🎉

What I did locally—due to lack of better understanding—is:

* move `pkgs/by-name/go/got/package.nix` to `pkgs/applications/version-management/got/default.nix`
* and add the following in `pkgs/top-level/all-packages/nix`:

```nix
  got = darwin.apple_sdk_11_0.callPackage ../applications/version-management/got { };
```

❓ How a package under `pkgs/by-name` enforce use of `darwin.apple_sdk_11_0`?
