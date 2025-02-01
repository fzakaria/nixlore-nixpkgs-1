From: "bugQ" <bugQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: media-downloader: requires mutagen module to embed thumbnail
Date: Sat, 01 Feb 2025 06:55:06 +0000
Message-ID: <276253.c2628816534@nixpkgs.nixlore.dev>
In-Reply-To: <276253@nixpkgs.nixlore.dev>
References: <276253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276253#issuecomment-2628816534
X-GitHub-Login: bugQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pay no heed to zendo, for while they may have a valid opinion, it is irrelevant to this issue. This is about a missing python package, not an issue with media-downloader itself. The proper fix for that would be done here, in this repo, within the [package definition](https://github.com/NixOS/nixpkgs/blob/047ebac174c408d6e5428b1865478893001276c5/pkgs/by-name/me/media-downloader/package.nix).

For now, you can simply provide mutagen through an override:

```nix
(pkgs.media-downloader.override {
  python3 = pkgs.python3.withPackages (pp: [ pp.mutagen ]);
})
```
