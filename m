From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.blosc2: make torch tests optional, enabled by default
Date: Tue, 18 Feb 2025 22:34:37 +0000
Message-ID: <383173.rc1960686532@nixpkgs.nixlore.dev>
In-Reply-To: <383173.patch.5cf57e19690d@nixpkgs.nixlore.dev>
References: <383173@nixpkgs.nixlore.dev> <383173.patch.5cf57e19690d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383173#discussion_r1960686532
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blosc2/default.nix b/pkgs/development/python-modules/blosc2/default.nix
> @@ -24,6 +24,8 @@
>    # tests
>    psutil,
>    pytestCheckHook,
> +  torch,
> +  runTorchTests ? true,

```suggestion
  runTorchTests ? lib.meta.availableOn stdenv.hostPlatform torch,
```
