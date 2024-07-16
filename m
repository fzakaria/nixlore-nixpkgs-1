From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added s390x option type via magic attributes
Date: Tue, 16 Jul 2024 14:24:16 +0000
Message-ID: <327665.c2231055526@nixpkgs.nixlore.dev>
In-Reply-To: <327665@nixpkgs.nixlore.dev>
References: <327665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327665#issuecomment-2231055526
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### how to use this before the change gets merged:
ofc you can just use this pr's nixpkgs but if you want to stick to a release rather than
using master (which you should do even if using unstable usually) you can do something like:
```nix

inputs.nixpkgs-s390x = {
  url = "github:bolives-hax/nixpkgs/add-qemu-s390x-binfmt";
};
```
```nix
# assuming nixpkgs-s390x is this pr defined like above
({...}: {
  disabledModules = [ 
      "system/boot/binfmt.nix"
  ];
  imports = [ 
    "${nixpkgs-s390x}/nixos/modules/system/boot/binfmt.nix" 
  ];
})
```
