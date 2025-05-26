From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Mon, 26 May 2025 19:24:35 +0000
Message-ID: <401565.c2910506895@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2910506895
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, sorry for using the term "type" twice here (once as the token that ends up in the config file and once as the special attr name). What you have is equivalent.

> In other words: there is a "magic" attribute here called "type" which has important semantics. To give a hint that it has special semantics, I think we should prefix it with one or two underscore. If we're targeting libconfuse specifically, I think we should call it `_name` or `__name` because that's the word for these "section types".

Right, I called it "type" because the dovecot config calls the *second* part the name. The first part I don't think gets an explicit name, at least in the documentation, and "type" fits for how it's used there.

(Also IMO having two related but different terms "name" and "title" is super confusing, at least in my mind those mean basically the same thing, and I certainly swapped them around when I was writing this just now. If we're trying to make this work for multiple config formats I would suggest not to keep them… Perhaps "section group/category" (might be a bit more generic as to what it's used for than "type") and "section tag/ID"?)
