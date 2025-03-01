From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: set 30 as default version and remove 28
Date: Sat, 01 Mar 2025 19:44:24 +0000
Message-ID: <386173.c2692383050@nixpkgs.nixlore.dev>
In-Reply-To: <386173@nixpkgs.nixlore.dev>
References: <386173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386173#issuecomment-2692383050
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for you contribution.

---

However, bumping default Emacs version has to go to `staging` if you do not [disable builds of epkgs](https://github.com/linj-fork/nixpkgs/commit/8d2e6a530786f1e9c9440f9cda3a841db1c769cb).  

Going through staging means delaying secure fixes.  Fortunately, given that we already have emacs30 available, just marking older versions as insecure and tell users to use emacs30 should be enough and this method has no delay.  See https://github.com/NixOS/nixpkgs/pull/386174.

---

Removing a package has to add an alias to `pkgs/top-level/aliases.nix`.

---

> the convention that seems to be in place here: support the current one (30) plus the previous one (29).

I would not consider that as convention.  `emacs28` was kindly kept to support a [downstream project][1] (CC @ckiee @Atemu) when we added `emacs29`.

Before that, only the latest stable release is maintained in Nixpkgs.

> the policy that regulates which versions of GNU Emacs are supported upstream

Upstream Emacs only support one release, i.e., the latest release.  I think we (downstream, Nixpkgs) should follow them since the divergence of version support policy between upstream Emacs and downstream Nixpkgs does incur maintenance burden such as backporting security fixes.

I once [took that maintenance burden][2].  However, if people want to have old and unsupported-by-upstream Emacs in Nixpkgs, they must take the maintenance burden because I, one of current Emacs maintainers, would like to use my limited spare time in other places in the future

[1]: https://github.com/nix-community/nix-doom-emacs
[2]: https://github.com/NixOS/nixpkgs/pull/298986
