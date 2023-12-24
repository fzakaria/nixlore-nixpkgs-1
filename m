From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] melpa: use newer `package-build.el` to work around a breaking change in Emacs 30
Date: Sun, 24 Dec 2023 13:12:00 +0000
Message-ID: <276401.c1868514265@nixpkgs.nixlore.dev>
In-Reply-To: <276401@nixpkgs.nixlore.dev>
References: <276401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276401#issuecomment-1868514265
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have pushed an additional commit to avoid using patches entirely and instead use the latest upstream `package-build` (which now has the appropriate workaround for Emacs 30).

There have been multiple incompatible changes in upstream `package-build`; I noticed that `package-build--package` will, unlike before, call `package-build-checkout-function` and `package-build-cleanup-function`. I set them both to `ignore` in order to preserve the semantics of what we had before (I assume Nix takes care of both fetching/checkout and cleanup).

I tested briefly by building Emacs 30 with some packages across a couple of revisions of the overlay (including an overlay commit, temporarily reverted only because it requires a change similar to what is in this PR, containing the upstream Emacs change that motivated this PR).
