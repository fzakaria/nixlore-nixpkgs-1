From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: 4.0.0 -> 4.0.3; add changelog
Date: Thu, 01 May 2025 18:36:35 +0000
Message-ID: <403110.c2845451039@nixpkgs.nixlore.dev>
In-Reply-To: <403110@nixpkgs.nixlore.dev>
References: <403110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403110#issuecomment-2845451039
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is something weird about this PR; I think for some reason `nh 4.0.0` is still packaged.

I am using https://github.com/NixOS/nixpkgs/commit/3afd19146cac33ed242fc0fc87481c67c758a59e on Darwin-ARM, though I doubt it matters.

`nh --version` still reports 4.0.0:

```console
$ realpath (which -a nh)
/nix/store/fxrcxqygagdjsjkn0c21q89rjq25xx1b-nh-4.0.3/bin/nh
$ nh --version
nh 4.0.0
$ /nix/store/fxrcxqygagdjsjkn0c21q89rjq25xx1b-nh-4.0.3/bin/nh --version
nh 4.0.0
```

Meanwhile, this works correctly:

```console
$ nix run github:nix-community/nh/v4.0.3 -- --version
nh 4.0.3
```


Moreover, I noticed that the hashes inside `pkgs/by-name/nh/nh/package.nix` are unchanged by this PR, e.g.

https://github.com/NixOS/nixpkgs/blame/3afd19146cac33ed242fc0fc87481c67c758a59e/pkgs/by-name/nh/nh/package.nix#L28
