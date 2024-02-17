From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/caddy: Caddy puts state in /var/lib/caddy/{.local/share/caddy,.config/caddy}
Date: Sat, 17 Feb 2024 19:17:00 +0000
Message-ID: <289153.c1950287372@nixpkgs.nixlore.dev>
In-Reply-To: <289153@nixpkgs.nixlore.dev>
References: <289153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289153#issuecomment-1950287372
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the question/issue about the Caddy package for Nix; but... can I respectfully ask what is "wacky" about using XDG vars for resource paths?

The wacky thing here, which I've never seen with any other service, is imitating the hidden (in a literal sense) directories one would see in a home directory, for a system service. This is mildly annoying for administration. 
> 
> We follow what is rather conventional for modern Unix systems, and the the [Go standard library](https://pkg.go.dev/os#UserCacheDir) does essentially the same logic for choosing config, cache, and home folders.

As I understand it, the XDG directories spec was not expected to be used on system services and thus its default subdirectories are unusual for system services. 
> 
> > ??? where is anything. it's hidden?
> 
> It is not hidden, it is documented right on the page you linked to and in some of the logs Caddy emits, too. You can also discover paths using `caddy environ`.

By hidden I mean literally the paths have dots at the start of directory names.
