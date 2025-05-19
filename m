From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: build with netgen enabled (fixes #382847)
Date: Mon, 19 May 2025 20:03:35 +0000
Message-ID: <408577.r2851866694@nixpkgs.nixlore.dev>
In-Reply-To: <408577@nixpkgs.nixlore.dev>
References: <408577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408577#pullrequestreview-2851866694
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Couple notes:
First of, welcome to nixpkgs :wave:

Second, make sure nixpkgs isn't broken in intermediary commits. This ensures people later bisecting through nixpkgs don't get dropped into a broken state between your changes. For this, it might make sense to do two commits:
- freecad: update python (contains the python312Packages bump)
- freecad: enable netgen support (with a commit message body that points to the issue, and a short explanation why.)

Adding `"-DBUILD_NETGEN=ON"` in a commit without adding `netgen` to inputs would be broken. Remember that commits need to follow the pattern `<package>: <change>`. Similarly, the PR title should probably be `freecad: add netgen support`. I am not a committer, i can't force-edit your title.

Further: The python changes are fine. While technically `python3Packages` is preferred over `python312Packages`, we will soon bump python to point to 3.13 by default, which would break shiboken2 (see https://github.com/NixOS/nixpkgs/pull/407932). This means pinning to 3.12 until we drop Qt5 from freecad is a good idea, you did everything right.
