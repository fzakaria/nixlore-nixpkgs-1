From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python3Packages.setuptoolsBuildHook:_deprecate_?= =?utf-8?q?=F0=9F=91=8B?=
Date: Sat, 10 May 2025 15:19:04 +0000
Message-ID: <405745.c2868960938@nixpkgs.nixlore.dev>
In-Reply-To: <405745@nixpkgs.nixlore.dev>
References: <405745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405745#issuecomment-2868960938
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that there are many packages that no one touches.

OK, but that's just a different thing then. That's essentially asking for a better way to ask for help for a big treewide migration like this. But I don't see how we could enforce anything like this via any kind of CI / deprecation / warning or so.

But yeah, if not enough packages are touched at all, then the effort to implement this kind of check might not be worth it.

> And the other problem is python-updates, where we touch too many packages to migrate them one by one.

This could be handled by only running this specific check on "regular" PRs, but on `python-updates`. Or by just flat out ignoring this CI check for python-updates and merging despite it. The nature of those kind of checks is, that this will not make other PRs fail, yet, because they don't apply for everything.
