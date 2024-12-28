From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard-networkd: use systemd credentials for privateKeyFile and presharedKeyFile
Date: Sat, 28 Dec 2024 00:49:08 +0000
Message-ID: <364078.c2564121103@nixpkgs.nixlore.dev>
In-Reply-To: <364078@nixpkgs.nixlore.dev>
References: <364078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364078#issuecomment-2564121103
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've addressed some issues regarding pre shared keys in #368684.

@pwaller your issue will probably not be fixed by those changes just yet although you can try anyways with something like

```nix
imports = [
  ./path/to/updated-module.nix
];

disabledModules = [
  "services/networking/wireguard-networkd.nix"
];
```
