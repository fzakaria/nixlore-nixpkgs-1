From: "elbaro" <elbaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanidm: server wants to write to /var/lib/kanidm/kanidm.db.klock which is mounted read-only
Date: Sat, 21 Dec 2024 01:34:31 +0000
Message-ID: <312012.c2557940704@nixpkgs.nixlore.dev>
In-Reply-To: <312012@nixpkgs.nixlore.dev>
References: <312012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312012#issuecomment-2557940704
X-GitHub-Login: elbaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the problem was `tls_chain=/var/lib/kanidm/chain.crt` and `tls_key=/var/lib/kanidm/key.pem`.
The module adds `BindReadOnlyPaths=parent_dir(tls_chain)` and `BindReadOnlyPaths=parent_dir(tls_key)` which makes `/var/lib/kanidm` read-only.
