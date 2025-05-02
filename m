From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "this system does not support the kernel namespaces that are required for sandboxing" when running in nspawn
Date: Fri, 02 May 2025 18:43:02 +0000
Message-ID: <405256.c2863185375@nixpkgs.nixlore.dev>
In-Reply-To: <405256@nixpkgs.nixlore.dev>
References: <405256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405256#issuecomment-2863185375
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This revised workaround seems to avoid polluting the parent container namespace:
```
 systemd.services.nix-daemon = {
    serviceConfig = {
      ExecStart = [
        ""
        "${pkgs.util-linux}/bin/unshare -m ${pkgs.writeShellScript "start-nix-daemon" ''
            mount proc -t proc /proc
            exec -a nix-daemon ${config.nix.package}/bin/nix-daemon --daemon
          ''}"
      ];
    };
  };
```
