From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: 0.5.1.0 -> 9.6.2
Date: Sun, 09 Jun 2024 23:07:34 +0000
Message-ID: <317840.c2156859930@nixpkgs.nixlore.dev>
In-Reply-To: <317840@nixpkgs.nixlore.dev>
References: <317840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317840#issuecomment-2156859930
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it only refer to the pkgs.wstunnel but CLI API should be the same. I didn't lookin to too much.

I have just barely looked at the cli flags, and the first thing that hits me is that they have changed from pascalCase to kebab-case. The available flags also did not seem to match up with the old ones completely. The package bump will probably break the module completely.

> I am okay to work them thru but not in this PR if possible. @h7x4 how usually this should be handled?

Tbh, I'm not sure what would be the usual way to handle it, if such a way even exists. It's not often that an update involves rewriting the program from the bottom up in another language. But in order to not render the module completely useless on the master branch, I think we either should introduce the package under another attribute name (e.g. `wstunnel-rust`, like you initially proposed) and keep the old package until we are able to fix the module, or we just wait with merging the PR until the module has been fixed in this same PR.
