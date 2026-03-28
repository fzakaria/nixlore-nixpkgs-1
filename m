From: "KiyoNetcat" <KiyoNetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam: Ability to enable systemd_loadkey
Date: Sat, 28 Mar 2026 01:04:46 +0000
Message-ID: <417965.c4146240573@nixpkgs.nixlore.dev>
In-Reply-To: <417965@nixpkgs.nixlore.dev>
References: <417965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417965#issuecomment-4146240573
X-GitHub-Login: KiyoNetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted something similar but with `plasma-login-manager` instead; here is the relevant config I used:
```
boot.initrd.systemd.enable = true;
services.displayManager = {
  defaultSession = "plasma";
  autoLogin = {
    enable = true;
    user = "kiyo";
  };
};
systemd.services.display-manager.serviceConfig.KeyringMode = "inherit";
security.pam.services.plasmalogin-autologin.text = pkgs.lib.mkBefore ''
  auth optional ${pkgs.systemd}/lib/security/pam_systemd_loadkey.so
  auth include plasmalogin
'';
```
With this config, I get dropped to the login manager's login screen instead of being automatically logged in. However, if I remove the `auth include plasmalogin` line, I do indeed get automatically logged in, but I still get prompted for my kwallet password. For reference, kwallet was set up to use the same password as my user, and I use the same password for LUKS and my user.
