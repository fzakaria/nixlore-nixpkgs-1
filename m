From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove with lib from meta
Date: Thu, 09 Jan 2025 02:32:04 +0000
Message-ID: <371862.c2579055462@nixpkgs.nixlore.dev>
In-Reply-To: <371862@nixpkgs.nixlore.dev>
References: <371862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371862#issuecomment-2579055462
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my honest opinion I don't find this something worth nit-picking over. The common complaint against using `with` is that it makes attribute use ambiguous for static analysis, and that's a very good argument when we consider using it in a global level (such as `with lib;` as the top of a nix file). I am in full agreement that we should NOT accept such a thing, but `meta` is a small attribute set block that does not cause any large issues.

I think the usage of `meta = with lib; {}` should be something left to the maintainer/author of the derivation. I do not think it's something that should have a specific requirement, especially because keeping or removing it has no practical benefit overall.
