From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Avoid top-level `with ...;` in `pkgs/development/haskell-modules`
Date: Sat, 30 Mar 2024 23:40:26 +0000
Message-ID: <299015.c2028497500@nixpkgs.nixlore.dev>
In-Reply-To: <299015@nixpkgs.nixlore.dev>
References: <299015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299015#issuecomment-2028497500
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another pro of `inherit`: tiny performance improvement over attribute selection.

The "which lib does it come from" con is somewhat alleviated by the explicit `inherit`, it just requires the annoying jumping.

In some cases, as in related Python PRs, it's possible to find smaller scopes for the large number of imports. It's a bit of code organisation issue, which can't easily be solved without tearing everything apart, or maybe not at all.

On top of removing `with`, I think this is net positive, however slightly. And arguably one can still shift things around if touching the code shows that it's impractical to work with.
