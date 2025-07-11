From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eduvpn-client: does not connect
Date: Fri, 11 Jul 2025 16:13:45 +0000
Message-ID: <424326.c3062893416@nixpkgs.nixlore.dev>
In-Reply-To: <424326@nixpkgs.nixlore.dev>
References: <424326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424326#issuecomment-3062893416
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the issue on my machine. It's likely caused by #421042, which removed some VPN plugins that are no longer enabled by default. Adding `networkmanager-openvpn` to my config using
```nix
networking.networkmanager.plugins = with pkgs; [ networkmanager-openvpn ];  
```
resolved the issue for me.
