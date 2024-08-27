From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: nixpkgs Install the specified version
Date: Tue, 27 Aug 2024 05:47:01 +0000
Message-ID: <337617.c2311621843@nixpkgs.nixlore.dev>
In-Reply-To: <337617@nixpkgs.nixlore.dev>
References: <337617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337617#issuecomment-2311621843
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eqfae those comments about downloading "gcc" are phishing, be careful

---

In nix, fixing version of a package can be done by either fixing the commit of Nixpkgs or fixing only the version of package.  The former is easy to do but has disadvantages such as not getting security updates.  The latter is done with `overrideAttrs`.  Here is its doc in the Nixpkgs manual: https://nixos.org/manual/nixpkgs/unstable/#sec-pkg-overrideAttrs.  Note that Rust packages does not support `finalAttrs` yet.  In addition, it is a bit tricky to use `overrideAttrs` for a Rust package for now.  There is an example in NixOS wiki: https://wiki.nixos.org/wiki/Rust#Using_overrideArgs_with_Rust_Packages.  Note that the overlay used there is optional.  I would say both of these documents are not very beginner-friendly😅. So yes, we need to improve the documentation.

Meanwhile, you can ask questions in [discourse](https://discourse.nixos.org/c/learn/9).  There is even a [dedicated space](https://discourse.nixos.org/c/learn/chinese/55) for Chinese users.  You can also ask questions in Matrix rooms such as [Nix / NixOS](https://matrix.to/#/#users:nixos.org) and [NixOS 中文](https://matrix.to/#/#zh-cn:nixos.org).  These rooms are quite active.

---

FYI, there is a [workaround](https://github.com/NixOS/nixpkgs/issues/336069) for wezterm.
