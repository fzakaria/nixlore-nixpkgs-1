From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.10.7 -> 0.11.5; stalwart-mail.webadmin: 0.1.20 -> 0.1.24
Date: Tue, 28 Jan 2025 10:37:11 +0000
Message-ID: <377252.c2618616075@nixpkgs.nixlore.dev>
In-Reply-To: <377252@nixpkgs.nixlore.dev>
References: <377252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377252#issuecomment-2618616075
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since there's now also a stalwart-cli package which depends on stalwart-mail's source, can we maybe update that too in one go? Looks like it just needs a hash update:
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/rw8p5vvi7jmx0psh75xhsajncd46z9sn-stalwart-cli-0.11.3-vendor.tar.gz.drv':
>          specified: sha256-9gqk26qCic1N8LHXLX3fWyk/oQr3QifbmPzAEWL6ZHo=
>             got:    sha256-0aF56BXPhcq4AIw08Ou3/J1vgFc23eY3kmV7tnhfe1w=
> ```

I've refactored that package to reuse the `cargoDeps` from stalwart-mail, this eliminates that need update the hash every time we update stalwart-mail.
