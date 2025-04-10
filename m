From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OCaml: default to version 5.3
Date: Thu, 10 Apr 2025 13:57:08 +0000
Message-ID: <397478.r2756949908@nixpkgs.nixlore.dev>
In-Reply-To: <397478@nixpkgs.nixlore.dev>
References: <397478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397478#pullrequestreview-2756949908
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Formatting is no longer optional and failing to do so can cause failures for other PRs. This is true since the treewide format and enforcement PR. https://github.com/NixOS/nixpkgs/pull/380990. 

Please see the approved and adopted RFC https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md

If you don’t like the output one suggestion could be to use this instead

```
assert lib.throwIf (lib.versionAtLeast ocaml.version "5.3") "eliom is not available for OCaml ${ocaml.version}" true;
```
