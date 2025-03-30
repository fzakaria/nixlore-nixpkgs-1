From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swaylock,swaybg: fix svg support
Date: Sun, 30 Mar 2025 16:44:01 +0000
Message-ID: <378270.c2764641749@nixpkgs.nixlore.dev>
In-Reply-To: <378270@nixpkgs.nixlore.dev>
References: <378270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378270#issuecomment-2764641749
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, this breaks loading pixbuf loaders via `programs.gdk-pixbuf.modulePackages`, which was the previous way to get svg (and webp) support in swaybg:
```
programs.gdk-pixbuf.modulePackages = [ pkgs.librsvg pkgs.webp-pixbuf-loader ];
```
