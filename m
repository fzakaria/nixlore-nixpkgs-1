From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/postgresql: fails to run in nixos-unstable (25.11.20250704.5c724ed)
Date: Sun, 06 Jul 2025 13:13:44 +0000
Message-ID: <422835.c3041481013@nixpkgs.nixlore.dev>
In-Reply-To: <422835@nixpkgs.nixlore.dev>
References: <422835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422835#issuecomment-3041481013
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me guess, there's one module that uses `$PSQL`? You can quickly check by looking at `/nix/store/dc2a4d20imwb80dmnmxch42baphr18ww-unit-script-postgresql-post-start/bin/postgresql-post-start`.

This variable doesn't exist anymore and generally, you shouldn't do these operations in ExecStartPost of postgresql.service (anymore), but in the post hook of postgresql-setup.service.

See https://github.com/NixOS/nixpkgs/blob/9827cb3b71fd727977537ebf42a61376206e8ae6/nixos/modules/services/databases/postgresql.md?plain=1#L94 (apparently the unstable docs on nixos.org aren't up to date :( ).
