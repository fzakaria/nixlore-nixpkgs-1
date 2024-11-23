From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qbittorrent: 5.0.1 -> 5.0.2; move to by-name; modernize derivation
Date: Sat, 23 Nov 2024 00:47:44 +0000
Message-ID: <358115.c2495159106@nixpkgs.nixlore.dev>
In-Reply-To: <358115@nixpkgs.nixlore.dev>
References: <358115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358115#issuecomment-2495159106
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need to duplicate most code in `pkgs/by-name/qb/qbittorrent-nox`, just add this in `pkgs/top-level/all-packages.nix`:

```
qbittorrent-nox = callPackage ../by-name/qb/qbittorrent/package.nix { guiSupport = false; };
```

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#changing-implicit-attribute-defaults

As for the apple-sdk version, I've asked in the matrix #macos:nixos.org:

> azuwis: I'm trying to fix moonlight-qt on x86_64-darwin https://hydra.nixos.org/build/278554147/nixlog/2 after https://github.com/NixOS/nixpkgs/pull/353256 merged, but not quite sure what apple-sdk shoud be used.
> 
> moonlight-qt on aarch64-darwin was build on hydra with default apple-sdk(11), seems works fine on my local machine with limited test.

> reckenrode: apple-sdk_11 should work if it builds on aarch64-darwin. For 25.05, both architectures will use the same SDK defaults.

I think the reason for that is the deployment target, if new apple SDK is used without specifying `darwinMinVersionHook`, may end up a binary that does not run in old macOS version.
