From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch `libxl` to search for `qemu-system-i386` properly
Date: Wed, 18 Dec 2024 10:18:23 +0000
Message-ID: <365890.c2550929993@nixpkgs.nixlore.dev>
In-Reply-To: <365890@nixpkgs.nixlore.dev>
References: <365890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365890#issuecomment-2550929993
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does every `dm` call expect an absolute path?

At least to check file existence via `access()`, it should be an absolute path (or it will look for current directory otherwise). 

As for executing QEMU after those long procedure of checking, it is done by `libxl__spawn_local_dm()`, and then maybe `libxl__exec()`, which will eventually use `execvp()` to execute QEMU, and `execvp()` can deal with executable in PATH.
