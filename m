From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wezterm
Date: Thu, 15 Aug 2024 18:49:16 +0000
Message-ID: <334650.c2291984849@nixpkgs.nixlore.dev>
In-Reply-To: <334650@nixpkgs.nixlore.dev>
References: <334650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334650#issuecomment-2291984849
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A failed update originally led me to the issue [Rust 1.80.0 breaks some packages](https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2273039711) and then to the [Merge-Request #334818](https://github.com/NixOS/nixpkgs/pull/334818).

@SuperSandro2000 Has this change changed anything about the basic functionality of WezTerm? At least for me it has destroyed the font rendering, only boxes are displayed instead of letters.

Here is a screenshot, on the left with the version from the previous [Revision #957d95fc](https://github.com/NixOS/nixpkgs/blob/957d95fc8b9bf1eb60d43f8d2eba352b71bbf2be/pkgs/applications/terminal-emulators/wezterm/default.nix) of my System Flake compared to [Revision #91b4c602](https://github.com/NixOS/nixpkgs/blob/91b4c602cc51732ec0d3a491684cd03f20773dec/pkgs/applications/terminal-emulators/wezterm/default.nix) of the merge request on the right and my broken Starship prompt.

![20240815_201621](https://github.com/user-attachments/assets/fe27b9ec-7546-41e9-b229-02b6cd24d4ae)


I have pinned the working terminal on the left back to the old revision in my system configuration.

The broken one on the right can be started with the following command.
```SH
nix-shell -p wezterm -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/91b4c602cc51732ec0d3a491684cd03f20773dec.tar.gz --command wezterm
```
