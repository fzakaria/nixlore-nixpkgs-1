From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libvlc (plugins.dat)
Date: Mon, 07 Apr 2025 08:27:17 +0000
Message-ID: <393651.c2782438819@nixpkgs.nixlore.dev>
In-Reply-To: <393651@nixpkgs.nixlore.dev>
References: <393651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393651#issuecomment-2782438819
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for some reason, my modification doesn't reflect on my build. Even when I work on arandr. I didn't see any changes. [@raboof](https://github.com/raboof) implemented the patch on his end and confirmed that it worked whereas nothing was showing on mine.

Ah I didn't realize you were still not seeing the effects of your changes. We should figure that out. I suspect you are building things with `nix-build '<nixpkgs>' -A libvlc`, is that correct? And you a nixpkgs checkout where you're making changes? It could be more reliable to do `nix-build /path/to/nixpkgs -A libvlc` instead (perhaps `'<nixpkgs>'` is not pointing to the copy you're editing)
