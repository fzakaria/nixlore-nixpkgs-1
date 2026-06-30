From: "mbtns" <mbtns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: mullvad-vpn: sync daemon and GUI
Date: Tue, 30 Jun 2026 08:00:06 +0000
Message-ID: <424929.c4841183171@nixpkgs.nixlore.dev>
In-Reply-To: <424929@nixpkgs.nixlore.dev>
References: <424929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424929#issuecomment-4841183171
X-GitHub-Login: mbtns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having the same issue on NixOS 26.11 (Unstable).
It appears that mullvad and mullvad-vpn packages are on different versions again.

https://github.com/user-attachments/assets/62e53519-fc56-4d2a-b58d-19a9b92fa17a
```
mullvad version
Current version       : 2026.3
mullvad-daemon version: 2026.2
Is supported          : true
Suggested upgrade     : 2026.3
```
After removing mullvad-vpn from the packages section and instead updating the service as suggested above
```
services.mullvad-vpn = {
  enable = true;
  package = pkgs.mullvad-vpn;
}; 
```
It now appears to work and strangely took the latest version
```
mullvad version 
Current version       : 2026.3
Is supported          : true
Suggested upgrade     : none
```
I would suggest to either update the [wiki](https://wiki.nixos.org/wiki/Mullvad_VPN) or sync the packages unless I am missing something here.

Also thanks to
 @cole-h
@jackrosenberg
@airone01
@SigmaSquadron
For maintaining these packages.
