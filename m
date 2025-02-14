From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix nvidia driver for 6.12
Date: Fri, 14 Feb 2025 09:54:50 +0000
Message-ID: <353636.c2658787351@nixpkgs.nixlore.dev>
In-Reply-To: <353636@nixpkgs.nixlore.dev>
References: <353636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353636#issuecomment-2658787351
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading to Nvidia drivers 570 solves the issue.

```nix
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.mkDriver {                                            
    version = "570.86.16"; # use new 570 drivers                                                            
    sha256_64bit = "sha256-RWPqS7ZUJH9JEAWlfHLGdqrNlavhaR1xMyzs8lJhy9U=";                                   
    openSha256 = "sha256-DuVNA63+pJ8IB7Tw2gM4HbwlOh1bcDg2AN2mbEU9VPE=";                                     
    settingsSha256 = "sha256-9rtqh64TyhDF5fFAYiWl3oDHzKJqyOW3abpcf2iNRT8=";                                 
    usePersistenced = false;                                                                                
};                 
```
