From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lunar-client: migrate to by-name and add updateScript
Date: Sun, 05 Nov 2023 21:48:44 +0000
Message-ID: <263015.r1714071299@nixpkgs.nixlore.dev>
In-Reply-To: <263015@nixpkgs.nixlore.dev>
References: <263015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263015#pullrequestreview-1714071299
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 263015` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- lunar-client

Hash & fetched binary works. Update script tested by setting version to `3.0.0` and running it, which correctly reset everything to the values in this PR. LGTM.

Was trying my hardest to see if `update-source-version` could be used instead of `sed`ing around in the package file, but it can't handle `appimageTools.wrapType2` -> `appimageTools.wrapAppImage` -> `buildFHSEnv` not setting a `version` :slightly_frowning_face:.

---

> also please lmk if this script will work with r-ryantm bot :)

If it works for `nix-shell maintainers/scripts/update.nix --argstr package lunar-client`, then it *should* work for the update bot.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
