From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bat: 0.24.0 -> 0.25.0
Date: Sat, 11 Jan 2025 13:36:44 +0000
Message-ID: <371913.c2585271992@nixpkgs.nixlore.dev>
In-Reply-To: <371913@nixpkgs.nixlore.dev>
References: <371913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371913#issuecomment-2585271992
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the only problem is that bat changed the shade of gray they use for line numbers and borders. I'll try to come up with a fix we could patch here today.

![test screenshot](https://github.com/user-attachments/assets/de0a685e-5d13-4d98-acc3-12f7dba261e7)

Edit: The color in the old bat was `[38;5;238m`, the color in my terminal now is `[38;2;131;148;150m`. The line number (and border) color is defined in https://github.com/sharkdp/bat/blob/dd3d1b8cdb0d089f90420d1ba743b8ead3ad77ad/src/printer.rs#L886-L909 as `gutter_style`. The old color is the `const DEFAULT_GUTTER_COLOR: u8 = 238;` few lines above. It looks like it is now taken from the theme. I am still trying to understand the code structure, as there is no such neither in my terminal, nor in the default theme Monokai Extended.
Edit2: I made a mistake in dec -> hex conversion. The color is the [default foreground](https://github.com/jonschlinkert/sublime-monokai-extended/blob/0ca4e75291515c4d47e2d455e598e03e0dc53745/Monokai%20Extended.tmTheme#L16) in Monokai Extended.
