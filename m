From: "nikita-talalai" <nikita-talalai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprpicker-debug is missing debug sections
Date: Mon, 11 Mar 2024 00:48:56 +0000
Message-ID: <294839.c1987445182@nixpkgs.nixlore.dev>
In-Reply-To: <294839@nixpkgs.nixlore.dev>
References: <294839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294839#issuecomment-1987445182
X-GitHub-Login: nikita-talalai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My thoughts about the problem:
[This makefile](https://github.com/hyprwm/hyprpicker/blob/2ef703474fb96e97e03e66e8820f213359f29382/Makefile#L51) controls how the program is built. There's a line https://github.com/NixOS/nixpkgs/blob/880992dcc006a5e00dd0591446fdf723e6a51a64/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix#L76 that seems to prevent debug symbols from being included in the final program, no matter what value debug option have. Buy I'm not familiar with that specific line https://github.com/NixOS/nixpkgs/blob/880992dcc006a5e00dd0591446fdf723e6a51a64/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix#L37 I didn't find it [here](https://github.com/NixOS/nixpkgs/blob/69ac79b3ffd2d8c2e8ab053ab11a8311649f35e8/pkgs/stdenv/generic/make-derivation.nix#L148). It might be an environment variable.
