From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Foldingathome ROCM GPU Support
Date: Tue, 27 Aug 2024 08:58:17 +0000
Message-ID: <304868.c2311953211@nixpkgs.nixlore.dev>
In-Reply-To: <304868@nixpkgs.nixlore.dev>
References: <304868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304868#issuecomment-2311953211
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you share one of the binaries that doesn't execute? Most likely the binary ELF headers are looking for those libraries in traditional paths.

If that's the case then we have a problem. Binaries are getting downloaded by the folding client and executed directly. There isn't a good way to `patchelf` those (unless somebody wants to work on a source patch).

One workaround for that is to also set [programs.nix-ld.enable](https://search.nixos.org/options?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=nix-ld), and then put the missing libraries in [programs.nix-ld.libraries](https://search.nixos.org/options?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=nix-ld)
