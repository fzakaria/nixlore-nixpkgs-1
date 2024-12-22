From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Version of prismlauncher can't see libraries located in The mods directory
Date: Sun, 22 Dec 2024 21:04:11 +0000
Message-ID: <367452.c2558599105@nixpkgs.nixlore.dev>
In-Reply-To: <367452@nixpkgs.nixlore.dev>
References: <367452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367452#issuecomment-2558599105
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because the Prism Launcher derivation in Nixpkgs does not include all libraries required by CEF to work. 

You can either configure https://github.com/nix-community/nix-ld, or override Prism Launcher as [described here](https://wiki.nixos.org/wiki/Prism_Launcher#Advanced) to add all missing libraries.

You can use `ldd` on the .so file to figure out which libraries you need.
