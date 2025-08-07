From: "sebaszv" <sebaszv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] copyparty: init at 1.18.0
Date: Thu, 07 Aug 2025 17:46:10 +0000
Message-ID: <422127.c3165174617@nixpkgs.nixlore.dev>
In-Reply-To: <422127@nixpkgs.nixlore.dev>
References: <422127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422127#issuecomment-3165174617
X-GitHub-Login: sebaszv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mkg20001 are you planning to add the nixos service as well? just fyi, there's one in upstream already, but it may not be up to nixpkgs quality standards

As mentioned here, upstream has packaged it themselves in the flake they provide, along with two other packages. They also have a NixOS module created exposed in the flake as well. I'm not sure if you've been referencing the work they've already done for packaging and module support, but it would seem to be a good place to look into. Their package is very simple and exposes all the optionals as parameters for easily overriding, just like the git package does for example. That seems like a much better approach than having the "editions" as you currently have it, and would follow nixpkgs conventions. Exposing aliases like we have for git (e.g. `gitFull` has all the optionals enabled) would be trivial here as well following that design.

The maintainers over there are working on an overhaul of their Nix packaging, which is being worked on here: <https://github.com/9001/copyparty/pull/253>. That is also something I would suggest paying attention to as make use of already existing efforts.

I currently don't have much time in the coming weeks to get into this, but sometime after I'll take a look into helping get this done.

- [flake.nix](https://github.com/9001/copyparty/blob/hovudstraum/flake.nix)
- [copyparty/contrib/package/nix](https://github.com/9001/copyparty/tree/hovudstraum/contrib/package/nix)
- [copyparty/contrib/nixos/modules](https://github.com/9001/copyparty/blob/hovudstraum/contrib/nixos/modules/copyparty.nix)
