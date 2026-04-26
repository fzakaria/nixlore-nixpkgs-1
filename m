From: "secufoe" <secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `patchShebangs` should error when unable to patch a shebang
Date: Sun, 26 Apr 2026 09:57:06 +0000
Message-ID: <289101.c4321769316@nixpkgs.nixlore.dev>
In-Reply-To: <289101@nixpkgs.nixlore.dev>
References: <289101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289101#issuecomment-4321769316
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also fails in cross compilation when the interpreter is not in `buildInputs`: https://github.com/NixOS/nixpkgs/pull/513048

This is especially nasty since it succeeds in native builds and only fails in cross compilation. It then only actually fails to execute the script on the installed system if `config.environment.shell.enable` is `false`, which disables `/bin/sh`.
