From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.libcst @ 1.7.0: Build fails on Darwin w/ `OperationNotPermitted`
Date: Mon, 31 Mar 2025 17:54:23 +0000
Message-ID: <394968.c2766979638@nixpkgs.nixlore.dev>
In-Reply-To: <394968@nixpkgs.nixlore.dev>
References: <394968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394968#issuecomment-2766979638
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Known issue with Nix on darwin: the sandbox doesn't allow reading the `$NIX_SSL_CERT_FILE`, because it's not in the allowlist in the default nix sandbox profile.
Try building with a relaxed sandbox.
