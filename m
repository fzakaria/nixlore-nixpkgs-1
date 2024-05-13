From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: KDE Connect/GSConnect requires TCP/UDP port 1714-1764 to work
Date: Mon, 13 May 2024 22:12:59 +0000
Message-ID: <311448.c2108891980@nixpkgs.nixlore.dev>
In-Reply-To: <311448@nixpkgs.nixlore.dev>
References: <311448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311448#issuecomment-2108891980
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use the [kdeconnect option](https://search.nixos.org/options?channel=unstable&show=programs.kdeconnect.enable&from=0&size=50&sort=relevance&type=packages&query=programs.kdeconnect) instead of adding it to your systemPackages, it will set up the ports for you.

``` nix
programs.kdeconnect = {
  enable = true;
  package = pkgs.gnomeExtensions.gsconnect;
};
```
The rule of thumb is you want to check for an option first before adding something as a package, or you'll come across issues like you did with the ports being closed. (I had the same problem with KDE Connect when I first started out!)
