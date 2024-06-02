From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: only generate completions if program can be executed
Date: Sun, 02 Jun 2024 22:52:26 +0000
Message-ID: <316749.c2144047010@nixpkgs.nixlore.dev>
In-Reply-To: <316749@nixpkgs.nixlore.dev>
References: <316749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316749#issuecomment-2144047010
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, since this kind of error will probably pop up on more packages, I would like to know if this is the best fix.

I think checking `stdenv.buildPlatform.canExecute stdenv.hostPlatform` is strictly better (more permissive while still avoiding errors) than `stdenv.buildPlatform == stdenv.hostPlatform`, but I also see `stdenv.hostPlatform.emulatorAvailable buildPackages` e.g. in https://github.com/NixOS/nixpkgs/blob/df2577c6a4938e291283b0d8fab175bf72a86b73/pkgs/tools/misc/broot/default.nix where the actual generation command then turns into something like `${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function bash > br.bash`.

Does the emulator fall back to a no-op/passthrough command if `stdenv.buildPlatform == stdenv.hostPlatform`? Is this overkill, or better than the `canExecute` variant?
