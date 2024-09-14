From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/openvpn: add extraArgs option"
Date: Sat, 14 Sep 2024 03:37:59 +0000
Message-ID: <341223.c2350814619@nixpkgs.nixlore.dev>
In-Reply-To: <341223@nixpkgs.nixlore.dev>
References: <341223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341223#issuecomment-2350814619
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI the issue I got was:
```nix
A definition for option `services.openvpn.servers.nordvpnfr.extraArgs' is not of type `list of string'
/nixos/modules/services/networking/openvpn.nix': null
```

This is because the type of the option is `list of string` while the default is `null`. If you change the default to `[]` - the empty list - it will work.
