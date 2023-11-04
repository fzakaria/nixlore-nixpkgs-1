From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closureInfo: handle empty path set explicitly
Date: Sat, 04 Nov 2023 12:26:38 +0000
Message-ID: <265414.r1713754438@nixpkgs.nixlore.dev>
In-Reply-To: <265414@nixpkgs.nixlore.dev>
References: <265414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265414#pullrequestreview-1713754438
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

After chatting in private with Linus we identified the issue: my patch dropped the builder instead of a `buildCommand` where stdenv is sourced. This also means that there's a `set -o pipefail` (the problematic command is the one for `$out/registration`) that makes the `jq|head` fail loud there.

That means the the solution in here is correct. THere's one comment (and the explanation in the commit should also be updated) then this is good to go.

That said, I think the Nix behavior is correct here: `closure: []` exists in `.attrs.json` which seems correct to me.
