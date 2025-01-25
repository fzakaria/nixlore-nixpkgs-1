From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sat, 25 Jan 2025 09:47:27 +0000
Message-ID: <369283.c2613867448@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2613867448
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can preserve the flexibility to override programmatically fetched packages and add manually defined ones without modifying the auto-generated files. We could place the generated file and the manual package definitions inside `pkgs/development/typst-packages`, reserve `pkgs/top-level/typst-packages.nix` to register the manual packages, and add some logic to prepend the auto-generated ones.

For the auto-generated files, serialization formats like JSON or TOML would be more structural and contain less boilerplate code. (TOML would be more git diff friendly than JSON as it doesn't have the trailing-comma-forbidding issue).
