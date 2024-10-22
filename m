From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Racket compiler unable to build executables because it is misclassified as interpreter?
Date: Tue, 22 Oct 2024 16:05:07 +0000
Message-ID: <350232.c2429687227@nixpkgs.nixlore.dev>
In-Reply-To: <350232@nixpkgs.nixlore.dev>
References: <350232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350232#issuecomment-2429687227
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This "classification" in either compiler or interpreter is only used to sort the nix files defining packages somewhat, so humans & computers have it easier navigating the large amount of Nix files. This classification does not result in a technical difference by itself. The only technical difference for Nix when building these packages (except their different `default.nix` files) is given in `top-level/all-packages.nix`:

https://github.com/NixOS/nixpkgs/blob/1997e4aa514312c1af7e2bda7fad1644e778ff26/pkgs/top-level/all-packages.nix#L14355

https://github.com/NixOS/nixpkgs/blob/1997e4aa514312c1af7e2bda7fad1644e778ff26/pkgs/top-level/all-packages.nix#L16486-L16488

IMO this is just a issue duplicate to #11698 which you mentioned yourself and which is still open.
