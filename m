From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytestCheckHook: fix Bash heredoc EOF outside subshell
Date: Sat, 03 May 2025 18:32:58 +0000
Message-ID: <403973.c2848750354@nixpkgs.nixlore.dev>
In-Reply-To: <403973@nixpkgs.nixlore.dev>
References: <403973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403973#issuecomment-2848750354
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this is confusing. Before this PR, I get this for the second test mentioned above (non existent glob):

```
...
original builder: /nix/store/lbw329diypjdljmc229l9h6zd51drp2v-pytest-check-hook/nix-support/setup-hook: line 41: warning: command substitution: 1 unterminated here-document
...
original builder: Enabled tests path glob "tests/test_foo*.py" does not match any paths. Aborting
testBuildFailure: Original builder produced exit code: 143
```

This very much looks like... the python code is actually running, despite the warning? Maybe the warning is actually false alarm... and we are "only" fixing the warning here, but not the actual feature.
