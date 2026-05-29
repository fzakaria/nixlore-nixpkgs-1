From: "mdonoughe" <mdonoughe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam: Ability to enable systemd_loadkey
Date: Fri, 29 May 2026 23:34:09 +0000
Message-ID: <417965.c4580656960@nixpkgs.nixlore.dev>
In-Reply-To: <417965@nixpkgs.nixlore.dev>
References: <417965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417965#issuecomment-4580656960
X-GitHub-Login: mdonoughe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did something similar with `security.pam.services.plasmalogin-autologin.rules.auth`, but I included the plasmalogin file like in the other comments instead of adding `pam_kwallet5.so` directly.

`rules` is intentionally undocumented, and your system might unexpectedly break: https://github.com/NixOS/nixpkgs/blob/f822e27a67f9c0c069b83b24fe8fc7ff6dad62dc/nixos/modules/security/pam.nix#L171-L191

But the `mkBefore` method surprisingly overwrote the entire file when I tried it so I went back to the `rules` method that had already worked for me without trying to figure out why `mkBefore` wasn't working as expected.
