From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Thu, 11 Jan 2024 14:00:00 +0000
Message-ID: <267259.c1887219171@nixpkgs.nixlore.dev>
In-Reply-To: <267259@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#issuecomment-1887219171
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, neither of those suggestions worked. Adding the extra config for gnome-keyring didn't resolve the "Secret Service daemon not running" issue, and adding `programs.protonvpn-gui' resulted in the following:
> 
> ```
>        error: The option `programs.protonvpn-gui' does not exist. Definition values:
>        - In `/etc/nixos/configuration.nix':                                                                                                                               
>            {                                                                         
>              enable = true;                                                                                                                                               
>            }                                                                                                                                                              
> ```

I believe programs.protonvpn with suboptions is better, e.g. 
```nix
programs.protonvpn = {
  enable = true;
  gui = true;
  cli = true;
}; 
```
