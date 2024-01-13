From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-channel: do not set empty nix-path when disabling channels
Date: Sat, 13 Jan 2024 13:26:40 +0000
Message-ID: <273170.c1890458884@nixpkgs.nixlore.dev>
In-Reply-To: <273170@nixpkgs.nixlore.dev>
References: <273170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273170#issuecomment-1890458884
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @oxalica The problem is that an empty NIX_PATH makes Nix use the default, which then includes the channels unless you have them deleted..

My argument is that, `NIX_PATH` is set by the module already. It is NOT empty without intentional setting/unsetting it (like `nix-shell` or `env`). It is not possible and unnecessary to prohibit user from reverting it at will.

For example, `EDITOR= sudoedit /file` or `nix-shell --pure --run '/path/to/sudoedit'` will call `nano` as fallback, even through `programs.nano.enable = false; programs.vim.defaultEditor = true;`. This is not considered a problem. Because the user deliberately unsetting the environment from the system configuration, and want to use the "true default" of `sudoedit`.
