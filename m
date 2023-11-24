From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: 55 -> 56
Date: Fri, 24 Nov 2023 20:28:51 +0000
Message-ID: <269668.c1826065798@nixpkgs.nixlore.dev>
In-Reply-To: <269668@nixpkgs.nixlore.dev>
References: <269668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269668#issuecomment-1826065798
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the new modules, imports in each module are resolved before running any code so just porting the code to the new syntax will not work. You need to either convert all affected import statements to regular statements using top-level await ([example](https://github.com/NixOS/nixpkgs/blob/0bd59c54ef06bc34eca01e37d689f5e46b3fe2f1/pkgs/desktops/gnome/core/gnome-shell-extensions/fix_gmenu.patch)) or move the typelib path manipulation to a separate file ([example](https://github.com/NixOS/nixpkgs/pull/269588#issuecomment-1825981800)).
