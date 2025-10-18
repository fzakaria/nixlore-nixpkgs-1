From: "cgahr" <cgahr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/Technitium_DNS_Server:_=E2=80=9Caccess_denied?= =?utf-8?q?=E2=80=9D_at_/var/lib/technitium-dns-server?=
Date: Sat, 18 Oct 2025 22:09:27 +0000
Message-ID: <416320.c3418871094@nixpkgs.nixlore.dev>
In-Reply-To: <416320@nixpkgs.nixlore.dev>
References: <416320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416320#issuecomment-3418871094
X-GitHub-Login: cgahr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Compiling ghc llvm clang almost every bisect is just way too much for running a test then discard right away... I search around and found this PR: [#383225](https://github.com/NixOS/nixpkgs/pull/383225) which fixes the problem. In the meantime you just do this in your configuration.nix:
> 
> ```
> systemd.services.technitium-dns-server.serviceConfig = {
>         WorkingDirectory = lib.mkForce null;
>         BindPaths = lib.mkForce null;
> };
> ```

Is there a similar workaround for nixOS version `25.05`?

EDIT: nevermind, I put `serviceConfig` under `services.technitium-dns-server` instead of `systemd.services.technitium-dns-server`.

I can confirm that the systemd service now starts correctly.
