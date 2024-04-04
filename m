From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules: make `apply` mergeable
Date: Thu, 04 Apr 2024 17:27:38 +0000
Message-ID: <301472.c2037786395@nixpkgs.nixlore.dev>
In-Reply-To: <301472@nixpkgs.nixlore.dev>
References: <301472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301472#issuecomment-2037786395
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you're recreating the traditional FHS problem of having only a single instance of a program, which has to satisfy all possible requirements simultaneously.

If you're sure that's what you want, you could improve the `programs.java` module to support all those requirements. Centralizing that makes sense because the requirements may interact. It also makes your improvements available to others, and invites others to share theirs, so you can make use of them too.

Otherwise, I would recommend nix shells for projects, and independent java packages for each service that needs one.
If some services have the same version and overrides, they may still share a store path, thanks to hashing.

If you don't want explicit support for the things you're doing, and you would rather expose the `apply` attribute through an option with a type like `endo` or `overlay`, as you say, you will have to figure out the numbers for your configuration somehow. I don't think that's exposed in `options` just yet, but maybe that could be added, perhaps in the form of raw definitions. I wonder how costly that is.
