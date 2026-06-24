From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.httpx: unset SSL_CERT_FILE in hook
Date: Wed, 24 Jun 2026 18:32:25 +0000
Message-ID: <395400.c4792462784@nixpkgs.nixlore.dev>
In-Reply-To: <395400@nixpkgs.nixlore.dev>
References: <395400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395400#issuecomment-4792462784
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change only concerns the build sandbox

Unfortunately, it also comes into play if you're doing `nix-shell -p 'python3.withPackages (ps: [ ps.httpx ])'` and expecting your `SSL_CERT_FILE` to be propagated into the `nix-shell`, as setup hooks run all the same.
