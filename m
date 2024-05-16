From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.openvpn.servers.<name>.authUserPass should allow paths
Date: Thu, 16 May 2024 20:15:18 +0000
Message-ID: <312283.c2116102594@nixpkgs.nixlore.dev>
In-Reply-To: <312283@nixpkgs.nixlore.dev>
References: <312283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312283#issuecomment-2116102594
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone looking for a workaround
```nix
services.openvpn.servers = {
    foobar  = { 
      config = ''
        config ${config.age.secrets.foobar-ovpn.path}
        auth-user-pass  ${config.age.secrets.foobar-auth-user-pass.path}
        '';
      updateResolvConf = false;
#      up = "${pkgs.update-systemd-resolved}/libexec/openvpn/update-systemd-resolved";
#      down = "${pkgs.update-systemd-resolved}/libexec/openvpn/update-systemd-resolved";
    };
  };
# uncomment above if you can't use this because you don't have the update-systemd-resolved flake
  programs.update-systemd-resolved.servers.cbxnet.includeAutomatically = true;
```
