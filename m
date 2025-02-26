From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Wed, 26 Feb 2025 22:08:02 +0000
Message-ID: <385366.c2686316198@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2686316198
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, something is re-setting this env-var.
Next step would be to look at `/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt` and check what kind of file it is?
Is it a plain file?
Is it a symlink?
If yes does it just point to `/nix/store/...-nss-cacert-3.108/etc/ssl/certs/ca-bundle.crt`?

What might possibly be setting this variable?
I'll ask others on Matrix.
