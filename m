From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix lints `Arg to lib.optional is a list` `*Flags not a list`
Date: Thu, 29 Aug 2024 18:11:48 +0000
Message-ID: <337743.c2318541453@nixpkgs.nixlore.dev>
In-Reply-To: <337743@nixpkgs.nixlore.dev>
References: <337743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337743#issuecomment-2318541453
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuilds are due to fixing `Arg to lib.optional is a list` in the dependency attributes

![image](https://github.com/user-attachments/assets/dd52e302-4e6d-45ca-9d61-320223d19473)


The dependency choosing in `mkDerivation` does not work with nested lists https://github.com/NixOS/nixpkgs/blob/5402c1eef90778655da26212d78fe8d4611319df/pkgs/stdenv/generic/make-derivation.nix#L304 

I'll split the `libass` change out which should reduce the rebuild count drastically but not to 0.
