From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcache-tools: fix udev patch to use bash from explicit path
Date: Sun, 20 Oct 2024 17:58:05 +0000
Message-ID: <350030.c2425156447@nixpkgs.nixlore.dev>
In-Reply-To: <350030@nixpkgs.nixlore.dev>
References: <350030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350030#issuecomment-2425156447
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pimeys: I already pointed you to the cause in the issue that you opened.

The problem is https://git.sr.ht/~pimeys/nixos/tree/bff8a0c999e581f6f46ddb78151f2fd4e1a2bd80/item/core/default.nix#L82
You add a sandbox path which will bind-mount `${pkgs.bash}/bin/sh` over `/bin/sh` in the sandbox. However, `${pkgs.bash}/bin/sh` is a symlink to `bash` in the same directory, and so because of the bind mount, this will resolve to `/bin/bash` in the sandbox, which doesn't exist.

This is why the check for the binaries fails for you, but doesn't for most people, because by default nix creates a `/bin/sh` in the sandbox that actually works.

So, I'm not against merging this PR, it's probably better in general to have fully-qualified paths in our udev rules that don't depend on the presence of `/bin/sh` in nixos (and in the sandbox). But your setup is fundamentally broken and you are likely to run into more issues like this down the line.

You could add another sandbox path to also create `/bin/bash` in the sandbox, which would make things work again. But I don't actually see why you configure your build sandbox like this to begin with, since nix already creates `/bin/sh` in the sandbox by default.
