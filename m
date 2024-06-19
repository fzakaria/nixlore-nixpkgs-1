From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snicat: installs generic binary name (sc)
Date: Wed, 19 Jun 2024 01:13:14 +0000
Message-ID: <320831.c2177338186@nixpkgs.nixlore.dev>
In-Reply-To: <320831@nixpkgs.nixlore.dev>
References: <320831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320831#issuecomment-2177338186
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw the `mv` command in `snicat`'s source and assumed it was renamed in nixpkgs:
https://github.com/NixOS/nixpkgs/blob/971ea0a28ad94b23d221c8377120340a303fc736/pkgs/by-name/sn/snicat/package.nix#L31

but you're right, it's `sc` in the upstream docs, not just a nixpkgs thing.

Here's my take: I created this issue because a two-letter name is pretty highly likely for collision, and I found an example too - I just reviewed #320821 (unmerged) which also has the binary `sc`. If a user puts both packages into the same package set, they would presumably collide, and one of the packages becomes unusable.

I don't think it makes sense to say either is more popular and has "rights" to the name. If anything, `smartcat` is pretty obscure too; both projects have <100 stars and <10 forks. I made my original suggestion in the interest of avoiding some future confusion for the end users, and my original assumption that we were renaming `snicat` just for nixpkgs.

If it's primarily a convenience naming, people can use `security.wrappers` (on NixOS) or use one of the trivial builders (on any system) to effectively rename one of the binaries. Or maybe we just leave it as is, and users use `lib.hiPrio` on the package that should "win" out, or use `lib.getExe pkgname` in scripts. Hopefully this issue is a decent signpost if we go with the latter option.
