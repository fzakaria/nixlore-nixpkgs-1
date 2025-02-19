From: "Khush-dev" <Khush-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't override Python when used with `withPackages` or `buildEnv`
Date: Wed, 19 Feb 2025 05:02:43 +0000
Message-ID: <341482.c2667515341@nixpkgs.nixlore.dev>
In-Reply-To: <341482@nixpkgs.nixlore.dev>
References: <341482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341482#issuecomment-2667515341
X-GitHub-Login: Khush-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also seems to affect `python313FreeThreading` as it overrides the `enableGIL` feature
```bash
$ nix-shell -p 'python313FreeThreading' --run 'python -VV'
Python 3.13.0rc2 experimental free-threading build (main, Sep  6 2024, 21:15:21) [Clang 16.0.6 ]
$ nix-shell -p 'python313FreeThreading.withPackages (ps: with ps; [ ])' --run 'python -VV'
Python 3.13.0rc2 (main, Sep  6 2024, 21:15:21) [Clang 16.0.6 ]
```
