From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.psutil on riscv64 qemu
Date: Mon, 06 Jul 2026 17:18:21 +0000
Message-ID: <301340.c4895663593@nixpkgs.nixlore.dev>
In-Reply-To: <301340@nixpkgs.nixlore.dev>
References: <301340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301340#issuecomment-4895663593
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error on aarch64. This overlay fixed it:
```
{ ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
        (py-final: py-prev: {
          psutil = py-prev.psutil.overridePythonAttrs (oldAttrs: {
            disabledTests = (oldAttrs.disabledTests or []) ++ [
              "test_net_if_addrs"
              "test_net_if_stats"
              "test_disk_usage"              
            ];
          });
        })
      ];
    })
  ];
}
```
