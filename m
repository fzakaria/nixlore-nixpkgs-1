From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vim: use full path in EDITOR environment variable
Date: Sun, 12 May 2024 23:42:10 +0000
Message-ID: <311114.c2106412906@nixpkgs.nixlore.dev>
In-Reply-To: <311114@nixpkgs.nixlore.dev>
References: <311114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311114#issuecomment-2106412906
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should not use store paths in environment variables, because environment variables usually are not being updated after `nixos-rebuild switch` or `nixos-rebuild test` and require session relog or system reboot to be applied.
> we couldn't use `${cfg.package}/bin/vim`?
