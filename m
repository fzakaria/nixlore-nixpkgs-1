From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Fri, 29 Mar 2024 00:26:36 +0000
Message-ID: <294347.c2026370114@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2026370114
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that would require temporarily removing documentation just to add it back in later, and i'm not convinced the field has much utility on its own.

In the best hypothesis you will need to do this anyway, since the history is too messy to be accepted right now.

(On the other hand we know no one cares about [commit guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) -- not until a bug requiring a dreadful bisect plus blame ~~and punishment~~.)

> yes, people could manually add it to their package

This is not my point. After all I was suggesting another _fallback logic_ above.

I am suggesting something else entirely here:

1. one commit with the bare minimal: the code that merely implements the field, without the fuss about the fallback heuristics
   - even the documentation can be ignored here; just the field, nothing more.
   - eventually it will require some rebase dancing
2. create a Git branch pointing to this commit (say `meta-repo-bare-minimal`) and open a PR from this against Nixpkgs.
3. Keep this current PR as-is, continued from the `meta-repo-bare-minimal`.
