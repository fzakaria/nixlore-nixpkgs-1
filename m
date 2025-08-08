From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd prevents adding options to user
Date: Fri, 08 Aug 2025 17:04:21 +0000
Message-ID: <352702.c3168721360@nixpkgs.nixlore.dev>
In-Reply-To: <352702@nixpkgs.nixlore.dev>
References: <352702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352702#issuecomment-3168721360
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the error message is a red herring. The actual issue (which you would see if you comment out the import of the `sshd.nix` file from the `nixos/modules/module-list.nix` file, and maybe others for that matter) is that the `users.users.<name>` option is _not_ extensible. It is defined [here](https://github.com/NixOS/nixpkgs/blob/55abd9841e394d3149e8a895c458d7808830a7dd/nixos/modules/config/users-groups.nix#L713) as an `attrsOf submodule` but that `submodule` is not extensible because its [`freeform`](https://nixos.org/manual/nixos/stable/#sec-freeform-modules) field is not set.
