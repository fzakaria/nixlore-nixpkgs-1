From: "mdesmedt" <mdesmedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam: Ability to enable systemd_loadkey
Date: Fri, 29 May 2026 23:20:05 +0000
Message-ID: <417965.c4580609705@nixpkgs.nixlore.dev>
In-Reply-To: <417965@nixpkgs.nixlore.dev>
References: <417965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417965#issuecomment-4580609705
X-GitHub-Login: mdesmedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW on NixOS 26.05 this is what I needed to do to get LUKS autologin for plasma-login-manager + kwallet to work:

```
# Enable plasma-login-manager
services.displayManager.plasma-login-manager = {
  enable = true;
  settings = {
    Autologin = {
      User = "USERNAME";
      Session = "plasma";
    };
  };
};

# Autologin with LUKS
boot.initrd.systemd.enable = true;
systemd.services.plasmalogin.serviceConfig.KeyringMode = "inherit";
security.pam.services.plasmalogin-autologin.rules.auth = {
  loadkey = {
    order = 0;
    control = "optional";
    modulePath = "${pkgs.systemd}/lib/security/pam_systemd_loadkey.so";
  };
  kwallet = {
    order = 1000;
    control = "optional";
    modulePath = "${pkgs.kdePackages.kwallet-pam}/lib/security/pam_kwallet5.so";
    args = [ "use_authtok" ];
  };
};
```
