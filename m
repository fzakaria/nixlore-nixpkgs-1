From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: fix splicing for rust hooks
Date: Wed, 26 Feb 2025 02:30:07 +0000
Message-ID: <369424.c2683739473@nixpkgs.nixlore.dev>
In-Reply-To: <369424@nixpkgs.nixlore.dev>
References: <369424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369424#issuecomment-2683739473
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavHau: I think this broke cross building some packages: https://github.com/NixOS/nixpkgs/issues/384662.

`nix build .#pkgsCross.aarch64-multiplatform.helix` breaks on `db4cf6cb1dd04630efa35706050884d18a700374` but works on `06d633e659b6bf004b309018d1edfa2a7a7010ae`

Would you be able to take a look? I am not an expert, but it seems like the nix build env is not successfully communicating to `cargo` that this should be a cross build.
