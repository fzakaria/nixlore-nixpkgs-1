From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Tue, 19 Aug 2025 14:34:38 +0000
Message-ID: <416165.c3201024505@nixpkgs.nixlore.dev>
In-Reply-To: <416165@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#issuecomment-3201024505
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module looks nice, thank you for working on it. As a note, at least for future PRs, I would encourage you to split them into multiple commits to make it easier to review.

In this instance, I would have done:

* Renaming the file to introduce the `sabnzbd` folder.
* Removed the hard-coded UID/GID.
* Add `settings` etc...
    * Perhaps split into two: first add `settings`, then a second commit to add the `ConfigObj` merge script and introduce secret settings.

---

To address your points in "Feedback needed":

* We should _not_ track _all_ settings, I agree with your stance of supporting the most useful and a couple non-obvious ones, as you've done here.
* I think leaving it possible to choose between declarative and imperative settings is good, no need to try to merge them.
    * However this should _not_ be a breaking change for users, as I asked/pointed out in my review.
* Finally, I think the `ConfigObj` generator _might_ be useful to contribute into `lib.generators` and `pkgs.formats`. This does not need to happen in this PR, we should also figure out what other program might make use of it, if and when we want to extract it from the module.
