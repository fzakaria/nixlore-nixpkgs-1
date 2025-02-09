From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: rendering on Asahi Linux broken with `nixpkgs` version but works with `AppImage`
Date: Sun, 09 Feb 2025 02:53:15 +0000
Message-ID: <379886.c2646040208@nixpkgs.nixlore.dev>
In-Reply-To: <379886@nixpkgs.nixlore.dev>
References: <379886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379886#issuecomment-2646040208
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrading to Electron 33 (which is what the AppImage uses) seems to fix the issue.

![Image](https://github.com/user-attachments/assets/028a7ccb-1222-4cc4-a0c0-a8886f125eed)

```nix
(pkgs.obsidian.override {
  electron = pkgs.electron_33;
})
```
