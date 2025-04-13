From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.options.mkPackageOption: use lib.showAttrPath
Date: Sun, 13 Apr 2025 17:04:55 +0000
Message-ID: <398066.c2800034828@nixpkgs.nixlore.dev>
In-Reply-To: <398066@nixpkgs.nixlore.dev>
References: <398066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398066#issuecomment-2800034828
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

I've amended the commit to add tests for the `defaultText` and `example` being attr-paths that contain non-[identifier](https://nix.dev/manual/nix/2.26/language/identifiers#identifiers) names.

---

I also noticed several test cases were declared in [`declare-mkPackageOption.nix`](https://github.com/NixOS/nixpkgs/blob/1357d0e79d065e2dce5b011270b2e63d678d74ac/lib/tests/modules/declare-mkPackageOption.nix) but not tested in [`modules.sh`](https://github.com/NixOS/nixpkgs/blob/1357d0e79d065e2dce5b011270b2e63d678d74ac/lib/tests/modules.sh#L314-L325), so I've added a [secondary commit](https://github.com/NixOS/nixpkgs/pull/398066/commits/4c26f960592bf42c63d66b873dd5781bdd6c80b2) to remedy that.

---

One other theoretical edge-case I noticed is when `name'` (used in `description`) is derived from the last element in the `name` attr-path, this could potentially contain markdown syntax which ought to be escaped.

I don't necessarily want to address that in this PR, and we don't seem to have a `lib.strings.escapeMD` yet either.

In such cases, users can manually specify `name` and `default` separately, so this isn't a _big_ deal.
