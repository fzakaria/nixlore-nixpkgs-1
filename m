From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacs: set 29 as default version and remove 28"
Date: Fri, 08 Dec 2023 00:59:23 +0000
Message-ID: <272785.c1846337092@nixpkgs.nixlore.dev>
In-Reply-To: <272785@nixpkgs.nixlore.dev>
References: <272785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272785#issuecomment-1846337092
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about power this off?

This is not a package with a truckload of dependency tree, like systemd or cmake.
It is just Emacs and its Elisp auto-generated plugins - a single trunk with many leaves.

Also, Emacs is not a hidden-but-very-important core package like systemd or SDL. It is an app that the users directly call and execute in their PCs.

It is simply insane that each and every release - or even a mere bugfix - of Emacs require sending it to staging because of the _mass rebuild of auto-generated plugins_.
Worse, the plugin auto-generation [is still buggy](https://github.com/NixOS/nixpkgs/issues/119586) after two years - we work around this by removing the files before generating them.

Also, there is nothing on the Staging branch that would be useful for Emacs that can't be done on the Master branch. Emacs does not need bleeding-edge mass-rebuild-triggering software to be built - the same compilers and the same autotools needed to build any other text editor,  or application for that matter, can be found on Master.

That being said, I suggest to remove the auto-generated Elisp packages from Hydra. The users can install these packages in their local PC-XT machines like they did in the good old times of Linux 2.4...
