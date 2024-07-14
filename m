From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Cargo.lock` considered harmful
Date: Sun, 14 Jul 2024 16:08:29 +0000
Message-ID: <327063.c2227398369@nixpkgs.nixlore.dev>
In-Reply-To: <327063@nixpkgs.nixlore.dev>
References: <327063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327063#issuecomment-2227398369
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I remember people recommending parsing the `Cargo.lock` file instead of using `cargoHash`, in order to have an easier time scanning for known vulnerabilities in dependencies.

For example, with `nix path-info -r --derivation '.#gnvim-unwrapped'` you can see without building anything which source dependencies it has.

But with `nix path-info -r --derivation '.#bingrep'` you just get a `bingrep-0.11.0-vendor.tar.gz.drv`.

Is this something we want to abandon, and either have ecosystem-specific tools, or wait for something like recursive Nix?
