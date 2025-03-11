From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix propagatedUserEnvPkgs when __structuredAttrs is true
Date: Tue, 11 Mar 2025 08:03:36 +0000
Message-ID: <388908.r2673273697@nixpkgs.nixlore.dev>
In-Reply-To: <388908@nixpkgs.nixlore.dev>
References: <388908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388908#pullrequestreview-2673273697
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just read the code, but I think this breaks the structuredAttrs = false case with multiple of those packages.

Those lines of code seemed to rely on the fact that those are separated by spaces and thus passed as separate arguments to printf / printWords - this won't work anymore right now.
