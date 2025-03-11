From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] postgresql: provide PL/Perl, PL/Python and PL/Tcl as packages
Date: Tue, 11 Mar 2025 15:56:14 +0000
Message-ID: <385859.r2674075723@nixpkgs.nixlore.dev>
In-Reply-To: <385859@nixpkgs.nixlore.dev>
References: <385859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385859#pullrequestreview-2674075723
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking out loud for a moment:

We can easily build postgres with tcl/python/perl support by default given the closure-size overhead is rather small (and at least python/perl are on most systems anyways).
Now, wouldn't it be easier to give the wrapper the ability to not only add postgresql extensions to its env, but also tcl/perl/python packages? E.g.

```nix
postgresql.buildEnv {
  postgresqlExtensions = ps: [ ... ];
  python3Packages = ps: [ ... ];
  python3Interpreter = pkgs.python3;
}
```

and let `postgresql.withPackages` be a wrapper for this (I'd argue that this is still what you want in most cases and I'd expect the fallout of just deprecating it rather high).

I'm wondering if this is a little simpler than splitting the pl* part into their own outputs and then "re-importing" this via the extension loading wrapper.

The implementation looks good so far.

Oh, and I'd like to apologize for not reviewing this earlier: was kinda busy with university exam stuff and being sick, so I didn't have the spoons for reviewing larger PRs.
