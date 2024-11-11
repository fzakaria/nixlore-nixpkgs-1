From: "ChrisPWillAtl" <ChrisPWillAtl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request:mergiraf
Date: Mon, 11 Nov 2024 03:38:57 +0000
Message-ID: <354822.c2467168403@nixpkgs.nixlore.dev>
In-Reply-To: <354822@nixpkgs.nixlore.dev>
References: <354822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354822#issuecomment-2467168403
X-GitHub-Login: ChrisPWillAtl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The part of the docs referring to copying the Cargo.lock file is before the part that mentions repositories missing a `Cargo.lock` - you either need a `cargoHash` or a vendored lock file. Doing a search suggests most Nix packaged crates are vendoring the lock file as per the docs e.g. this one here has a Cargo.lock in its repository but still vendors it https://github.com/NixOS/nixpkgs/blob/87e3803821210c537acfce075adf5cd030e963b3/pkgs/by-name/ta/tabby/package.nix#L128

I'm not sure as to the reasoning it has to be this way or if it's the root cause of your error though, simply pointing out that the docs aren't being followed and it isn't consistent with the other Rust packages in this repo.
