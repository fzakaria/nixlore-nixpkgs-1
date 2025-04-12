From: "hashaam-011" <hashaam-011@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zitadel: initialization requires admin credentials to create database/role
Date: Sat, 12 Apr 2025 23:31:00 +0000
Message-ID: <393873.c2799115727@nixpkgs.nixlore.dev>
In-Reply-To: <393873@nixpkgs.nixlore.dev>
References: <393873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393873#issuecomment-2799115727
X-GitHub-Login: hashaam-011
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @azahi, I’ve submitted a pull request to fix this issue: [[link to your PR]](https://github.com/NixOS/nixpkgs/pull/398233).

 I modified the existing Zitadel module in `nixos/modules/services/web-apps/zitadel.nix` to use `services.postgresql.ensureDatabases` and `ensureUsers` to set up the database and role declaratively, removing the need for admin credentials during initialization. It switches to `start-from-setup` when admin credentials aren’t provided, while maintaining compatibility with `start-from-init` if admin credentials are present. I couldn’t fully test the service because the `zitadel` package was not found in my environment, but I verified the configuration builds with `nix-build` and added a test in `nixos/tests/zitadel.nix`. Let me know if there’s anything I need to adjust!
