From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam: Ability to enable systemd_loadkey
Date: Sat, 02 Aug 2025 00:03:40 +0000
Message-ID: <417965.c3146033053@nixpkgs.nixlore.dev>
In-Reply-To: <417965@nixpkgs.nixlore.dev>
References: <417965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417965#issuecomment-3146033053
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There actually is a fairly easy way to do this, for instance, for SDDM and KDE:
```nix
# The default /etc/pam.d/sddm-autologin doesn't invoke auth pam_kwallet5.so
# Thus we need to manually do it with auth include sddm
security.pam.services.sddm-autologin.text = pkgs.lib.mkBefore ''
  auth optional ${pkgs.systemd}/lib/security/pam_systemd_loadkey.so
  auth include sddm
'';
```
