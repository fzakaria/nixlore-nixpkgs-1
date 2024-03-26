From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lesspipe: cross-compilation regressed
Date: Tue, 26 Mar 2024 22:51:24 +0000
Message-ID: <295072.c2021600289@nixpkgs.nixlore.dev>
In-Reply-To: <295072@nixpkgs.nixlore.dev>
References: <295072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295072#issuecomment-2021600289
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abathur: 

`xdg-utils` and `lesspipe` cross compiling are still broken on your branch because of the unrelated issue https://github.com/NixOS/nixpkgs/pull/298001 (which has now been fixed). You may want to rebase again. 

should be good after that though (I am testing now).

edit: for the curious:

```
nix why-depends /nix/store/xcxi6fl12adwydjr2w17rpdfm3wjzxlg-lesspipe-aarch64-unknown-linux-gnu-2.11.drv /nix/store/dviya5x6lqfdgd7vy0lb57yhnv38maz1-gnupg-aarch64-unknown-linux-gnu-2.4.5.drv
/nix/store/xcxi6fl12adwydjr2w17rpdfm3wjzxlg-lesspipe-aarch64-unknown-linux-gnu-2.11.drv
└───/nix/store/x8g0fpy9q5kqfnckhz2y3j9275bwq48p-procps-aarch64-unknown-linux-gnu-3.3.17.drv
    └───/nix/store/50n42w9i17nihq2gwvq7jzyfkny8033j-systemd-aarch64-unknown-linux-gnu-255.4.drv
        └───/nix/store/dviya5x6lqfdgd7vy0lb57yhnv38maz1-gnupg-aarch64-unknown-linux-gnu-2.4.5.drv


nix why-depends /nix/store/r96m4r72qig5a4qvphv0337d1jfiynqy-xdg-utils-aarch64-unknown-linux-gnu-1.2.1.drv /nix/store/dviya5x6lqfdgd7vy0lb57yhnv38maz1-gnupg-aarch64-unknown-linux-gnu-2.4.5.drv
/nix/store/r96m4r72qig5a4qvphv0337d1jfiynqy-xdg-utils-aarch64-unknown-linux-gnu-1.2.1.drv
└───/nix/store/x8g0fpy9q5kqfnckhz2y3j9275bwq48p-procps-aarch64-unknown-linux-gnu-3.3.17.drv
    └───/nix/store/50n42w9i17nihq2gwvq7jzyfkny8033j-systemd-aarch64-unknown-linux-gnu-255.4.drv
        └───/nix/store/dviya5x6lqfdgd7vy0lb57yhnv38maz1-gnupg-aarch64-unknown-linux-gnu-2.4.5.drv
```
