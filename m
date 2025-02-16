From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich-machine-learning-1.118.2
Date: Sun, 16 Feb 2025 14:57:32 +0000
Message-ID: <352113.c2661468824@nixpkgs.nixlore.dev>
In-Reply-To: <352113@nixpkgs.nixlore.dev>
References: <352113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352113#issuecomment-2661468824
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fails cause of mxnet-1.9.1 is marked as broken.

Here is my overlay to "fix" mxnet. The cuda acceleration is not needed AFAIK. 

```
  # https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue%20mxnet
  # https://github.com/NixOS/nixpkgs/commit/b96c7caea612ea494806f109b76e05e81220dcbb
  # It's possible to get mxnet to compile with cuda 11, but this will be removed from nix very soon, so just turn off cuda completely.
  # However, leave cudaSupport = true, so opencv can still compile with cuda enabled.
  mxnet =
    prev.mxnet.overrideAttrs
      (old: {
        meta.broken = false;
        cmakeFlags = old.cmakeFlags ++ [ "-DUSE_CUDA=OFF" ];
      });
```

Now I'm back to the original build failure
