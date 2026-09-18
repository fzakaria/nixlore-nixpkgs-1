From: "Derpitron" <Derpitron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/radicale: broken PAM auth plugin
Date: Fri, 18 Sep 2026 13:14:27 +0000
Message-ID: <394829.c5730515373@nixpkgs.nixlore.dev>
In-Reply-To: <394829@nixpkgs.nixlore.dev>
References: <394829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394829#issuecomment-5730515373
X-GitHub-Login: Derpitron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, I use the following, and it works
```nix
  services.radicale.package = pkgs.radicale.overridePythonAttrs (old: {
    dependencies = (old.dependencies or []) ++ [ pkgs.python3Packages.python-pam ];
  });
  security.pam.services.radicale = {
    unixAuth = true;
  };
  systemd.services.radicale.serviceConfig.SystemCallFilter = lib.mkForce [
    "@system-service"
    "~@resources"
  ];
  systemd.services.radicale.serviceConfig.SupplementaryGroups = [ "shadow" ];
```
