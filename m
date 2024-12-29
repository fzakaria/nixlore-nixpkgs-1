From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numbat: unbreak on darwin
Date: Sun, 29 Dec 2024 12:22:11 +0000
Message-ID: <366999.c2564707695@nixpkgs.nixlore.dev>
In-Reply-To: <366999@nixpkgs.nixlore.dev>
References: <366999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366999#issuecomment-2564707695
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both Darwin platforms build for me, LGTM (nixpkgs-review didn't pick up the changes, I ran the builds manually)

@harry-xm Nix on aarch64-darwin can automatically build x86_64-darwin packages via Rosetta emulation. You need to set the [systems property](https://daiderd.com/nix-darwin/manual/index.html#opt-nix.buildMachines._.systems) in your Nix config, then do a `nix build --option system x86_64-darwin`.
