From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Notiflut
Date: Mon, 10 Jun 2024 18:15:26 +0000
Message-ID: <316160.c2159005637@nixpkgs.nixlore.dev>
In-Reply-To: <316160@nixpkgs.nixlore.dev>
References: <316160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316160#issuecomment-2159005637
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into some snags packaging this. For some reason upstream has a generator script that always executes `cargo install protoc-gen-prost` without checking whether it already exists in PATH. Running `cargo install` is not allowed in Nix builders due to lack of internet access, so we have to patch it out for now. See https://github.com/cunarist/rinf/issues/366
