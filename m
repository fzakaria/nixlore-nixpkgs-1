From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue: VentoyGUI missing & no app shortcut created..
Date: Fri, 19 Jan 2024 13:24:24 +0000
Message-ID: <282036.c1900421762@nixpkgs.nixlore.dev>
In-Reply-To: <282036@nixpkgs.nixlore.dev>
References: <282036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282036#issuecomment-1900421762
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I managed to do it by adding your code inside round brackets `(...)` inside `systemPackages`. 
Such options should be simply added to the package description directly ( https://search.nixos.org/packages ).
There is no need to make an extra wiki page for such a small **(but also important)** option, do you agree :) ?
```
environment.systemPackages = with pkgs; [

    # either withGtk3 or withQt5
    (pkgs.ventoy.override { withGtk3 = true; })

];
```
So this:
![Bildschirmfoto vom 2024-01-19 14-29-47](https://github.com/NixOS/nixpkgs/assets/4227548/665f6a4b-9ee8-4353-968e-1ff53ec381e3)

Should become this:
![Bildschirmfoto vom 2024-01-19 14-34-06](https://github.com/NixOS/nixpkgs/assets/4227548/9e008352-eca9-4b03-a3da-ae8655f243cb)

A new user would never look inside the package source and try to guess this by himself..
