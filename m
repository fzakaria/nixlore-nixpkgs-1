From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMFFull: remove legacy CSM attribute, add `tlsSupport`
Date: Thu, 07 Dec 2023 17:23:47 +0000
Message-ID: <272340.c1845776398@nixpkgs.nixlore.dev>
In-Reply-To: <272340@nixpkgs.nixlore.dev>
References: <272340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272340#issuecomment-1845776398
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this needs to be a top level package so that this particular set of options is tested and cached for the common use case of running a Windows 10/11 VM with passthrough GPU.  I'm currently using the setup below to enable a windows 11 gaming vm, but on pretty much every nixos rebuild it requires a twenty minute ovmf recompile.  The two existing attributes are both unusable for me; `pkgs.OVMF` is missing TPM support, and `pkgs.OVMFFull` hangs on startup.

```nix
  virtualisation = {
    libvirtd = {
      enable = true;
      qemu = {
        ovmf = {
          enable = true;

          # csm breaks w11 boot
          packages = [(pkgs.OVMF.override {
            secureBoot = true;
            tpmSupport = true;
            csmSupport = false;
          }).fd ];
        };
        ...
      }
    }
  }
}
```
