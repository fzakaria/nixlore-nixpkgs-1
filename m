From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Mon, 26 May 2025 06:28:04 +0000
Message-ID: <406825.c2908695215@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2908695215
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does that work if the problem is that the existence of attribute paths in some way depends on the value of `pkgs.path`? (If the actual release checks don’t catch this then I suppose it’s fine, though. But IIRC they do?)

Interesting. Correct - this would not be caught. Attrpath generation takes ~ 20-30s per system. Thus, doing this with both paths for all systems in sequence would take max 4 mins. I'd say we could run this as a separate job, independent of everything else. This would make it easy to only run this in the merge queue later, which should be enough for what is probably very much an edge case.
