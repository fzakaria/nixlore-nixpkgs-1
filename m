From: "joneshf" <joneshf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing completion for crane package
Date: Fri, 20 Jun 2025 22:21:15 +0000
Message-ID: <310606.c2993039158@nixpkgs.nixlore.dev>
In-Reply-To: <310606@nixpkgs.nixlore.dev>
References: <310606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310606#issuecomment-2993039158
X-GitHub-Login: joneshf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent a decent amount of time trying to figure out why I didn't have completions, so to hopefully save others from running into a similar issue…Turns out, the [`crane` package](https://search.nixos.org/packages?channel=unstable&show=crane) is only the [`crane` output](https://github.com/NixOS/nixpkgs/blob/08f22084e6085d19bcfb4be30d1ca76ecb96fe54/pkgs/by-name/go/go-containerregistry/package.nix#L34) of the derivation, which doesn't include the other stuff like the completions. The [`go-containerregistry` package](https://search.nixos.org/packages?channel=unstable&show=go-containerregistry) is the package with the `out` output that includes both the `crane` binary and the other stuff, like the completions.

**tl;dr;** use `go-containerregistry` if you want `crane` and its completions.
