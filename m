From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cupsd: CUPS cannot resolve mDNS printer addresses via avahi: System error
Date: Sat, 22 Nov 2025 14:25:23 +0000
Message-ID: <395253.c3566755342@nixpkgs.nixlore.dev>
In-Reply-To: <395253@nixpkgs.nixlore.dev>
References: <395253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395253#issuecomment-3566755342
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try this

```nix
{
  services.printing.enable = true;
  services.resolved.enable = true;
  services.avahi = {
    enable = true;
    openFirewall = true;
  };
}
```
