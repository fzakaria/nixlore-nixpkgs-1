From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `zsh` depends on deprecated `pcre`
Date: Mon, 26 May 2025 08:35:03 +0000
Message-ID: <411056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411056
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zsh` depends on the deprecated `pcre` library.

https://github.com/NixOS/nixpkgs/pull/241781 explicitly fixed this "feature" in 2023.

However, `pcre` is EOL. There are ongoing efforts to migrate to `pcre2` and drop `pcre` where possible. See also https://github.com/NixOS/nixpkgs/issues/356387.

The original `pcre` was removed even from Debian. It makes little sense to be building `pcre` support based on the EOL `pcre`. Please either update to `pcre2` if possible, or remove the `--enable-pcre` logic in https://github.com/NixOS/nixpkgs/blob/063f43f2dbdef86376cc29ad646c45c46e93234c/pkgs/by-name/zs/zsh/package.nix#L89

cc maintainers @pSub @Artturin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411056
