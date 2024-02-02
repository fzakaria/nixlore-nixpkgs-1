From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-bin_latest: 7.5.1 -> 8.0.0
Date: Fri, 02 Feb 2024 21:55:10 +0000
Message-ID: <285888.c1924760282@nixpkgs.nixlore.dev>
In-Reply-To: <285888@nixpkgs.nixlore.dev>
References: <285888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285888#issuecomment-1924760282
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohh sorry you're right, this is not a case where that PR would've helped. Looking at the first commit in this PR (https://github.com/NixOS/nixpkgs/pull/285888/commits/42a8cabeeb8a8270203a5d831c529f4258632dc5), for all CI can see, `onlyoffice-bin_8_0` is indeed a new package using `callPackage`, therefore it would have to go into `pkgs/by-name`.

On one hand, if you have completely separate expressions, migration to `pkgs/by-name` sounds good. However in this case I do see the potential to refactor these to have more shared code, which then wouldn't work the same in `pkgs/by-name`.

I'd say that's up to the maintainers, especially also the decision of whether it makes sense to keep pinned old versions around.

Something generally important though: Don't remove top-level attributes without adding at least a `throw` alias in `aliases.nix` to say why it got removed.
