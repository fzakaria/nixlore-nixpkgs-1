From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove with lib from meta
Date: Sun, 19 Jan 2025 09:53:45 +0000
Message-ID: <371862.c2600786681@nixpkgs.nixlore.dev>
In-Reply-To: <371862@nixpkgs.nixlore.dev>
References: <371862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371862#issuecomment-2600786681
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the main issues I see right now, that has been emphasized by the creation of #373573 and #373548, is that there are still _more_ occurences of `meta = with lib; { ... }` than the now preferred pattern.
This can be a source of frustration for new contributors, who either learn by reading existing package definitions or just wanted to do a simple update PR that didn't even touch the meta section.
I think it's fine to point out in bigger refactorings of a package, and also of course for completely new packages, but a treewide change would be benefitial in providing improved learning material and removing this nit from PRs that are unrelated to where the `with lib;` occured.

As mentioned here by other comments, the alternative to a treewide would be to resist the temptation to request a removal of `with lib;` on every opportunity and simply refactoring it yourself when you come accross it in your own PRs.
