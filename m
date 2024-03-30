From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Avoid top-level `with ...;` in `pkgs/development/haskell-modules`
Date: Sat, 30 Mar 2024 22:12:15 +0000
Message-ID: <299015.c2028481026@nixpkgs.nixlore.dev>
In-Reply-To: <299015@nixpkgs.nixlore.dev>
References: <299015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299015#issuecomment-2028481026
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the long import lists are annoying to book keep getting rid of the with statement is worth it. So thank you for that.

However most of the changes in this PR are converting `lib.foo` to `inherit (lib) foo`. Since this has nothing to do with `with` they need a different and stronger justification. Let’s collect some argument.

Pro:

* shorter code
* We already do this for some functions in some files in `haskell-modules`
* consistent way of importing things

Cons:

* harder to tell whether an imported library function is from lib or haskellLib.
* Increases "annoying bookkeeping" implying potential merge conflicts and jumping in the file during development.
* Adds noise to this PR, could be done separately

Maybe others have other arguments? I am on the fence.

Thank you anyway for pushing this. While resistance is to be expected I appreciate that people are trying to work on nixpkgs code quality.
