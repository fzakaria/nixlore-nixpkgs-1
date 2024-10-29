From: "GHOSCHT" <GHOSCHT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JavaFX can not find glassgtk3
Date: Tue, 29 Oct 2024 22:03:41 +0000
Message-ID: <338165.c2445412427@nixpkgs.nixlore.dev>
In-Reply-To: <338165@nixpkgs.nixlore.dev>
References: <338165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338165#issuecomment-2445412427
X-GitHub-Login: GHOSCHT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case it was enough to edit the LD_LIBRARY_PATH.
```
LD_LIBRARY_PATH = "${pkgs.libGL}/lib:${pkgs.gtk3}/lib:${pkgs.glib.out}/lib:${pkgs.xorg.libXtst}/lib";
```
I think libXtst would probably be enough to add, but I left the others there for compatibility/laziness reasons.
source: [some random blog I found](https://thangqt.com/notes/nixos/javafx)
