From: "genevieve-me" <genevieve-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow pre-/post-releases in pythonRuntimeDepsCheckHook
Date: Fri, 05 Apr 2024 13:42:21 +0000
Message-ID: <301698.c2039838223@nixpkgs.nixlore.dev>
In-Reply-To: <301698@nixpkgs.nixlore.dev>
References: <301698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301698#issuecomment-2039838223
X-GitHub-Login: genevieve-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, not getting an alpha release by default does make sense for upstream behavior. However, I tried specifying pre-releases and still find the results a little odd, eg `Requirement("foo>0.1.dev1").specifier.contains("1.0.dev1")` is False.

Getting back to nixpkgs, is there a policy about packaging developmental releases? My naive reaction is that they will often fail pythonRuntimeDepsCheckHook for most packages consuming them as a dependency, so it would be nice to avoid that, but I'm sure there is a lot of context I'm missing.

For example, the exact python library that bit me was psycopg-pool, and I don't face the issue with a small patch to nixpkgs to build it from the `pool-3.2.1` tag instead of the same tag as its parent `psycopg`. Would such a PR be welcome?
