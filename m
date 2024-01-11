From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: fix getKeyLocations when listsnaps=on
Date: Thu, 11 Jan 2024 15:24:28 +0000
Message-ID: <280296.c1887410273@nixpkgs.nixlore.dev>
In-Reply-To: <280296@nixpkgs.nixlore.dev>
References: <280296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280296#issuecomment-1887410273
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~now that I think about it, we *really* ought to just be filtering down to just the `encryptionroot` datasets; but this should do for now~~ Actually, this is implicitly done because non-`encryptionroot` datasets have `keylocation=none`, which our while loop skips over. What *this* fixes is that snapshots output `-` in the keylocation column instead of `none`.
