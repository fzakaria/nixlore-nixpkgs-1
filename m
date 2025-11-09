From: "benibaumi" <benibaumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'IPsec Settings...' button greyed out in Plasma L2TP networkmanager GUI
Date: Sun, 09 Nov 2025 18:32:49 +0000
Message-ID: <336660.c3508664012@nixpkgs.nixlore.dev>
In-Reply-To: <336660@nixpkgs.nixlore.dev>
References: <336660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336660#issuecomment-3508664012
X-GitHub-Login: benibaumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue on NixOS, where Plasma NM can’t find the ipsec binary because it only searches /sbin and /usr/sbin, as already mentioned above.

My tmp workaround: I fixed it by adding a tmpfiles rule that creates a symlink to the StrongSwan binary from the Nix store in my configuration.nix:

`systemd.tmpfiles.rules = [
    "L+ /usr/sbin/ipsec - - - - ${pkgs.strongswan}/sbin/ipsec"
  ];`

After rebuilding, the IPsec Settings… button in the Plasma L2TP dialog became active and configuration worked correctly.

System info:

` - system: `"x86_64-linux"`
 - host os: `Linux 6.12.56, NixOS, 25.05 (Warbler), 25.05.812242.3de8f8d73e35`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/d6891wvkwmzjg2paph543qnz7ly6bi98-nixos-25.05/nixos`
`
