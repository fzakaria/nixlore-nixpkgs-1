From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscaled: missing runtime dependency `su`
Date: Fri, 27 Sep 2024 13:57:03 +0000
Message-ID: <344803.c2379348569@nixpkgs.nixlore.dev>
In-Reply-To: <344803@nixpkgs.nixlore.dev>
References: <344803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344803#issuecomment-2379348569
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That IS a special problem. Afaik `pkgs.shadow` provides `bin/su`, though it will not have it with the `setuid` bit. On NixOS this is usually handled by `security.wrappers`, and on other distros this is usually baked into their package. This poses a problem since we'd need a reference to `su` from outside of the `/nix/store` context..
