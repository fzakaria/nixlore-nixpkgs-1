From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pre-commit: fix meta hooks
Date: Tue, 26 Nov 2024 17:45:00 +0000
Message-ID: <306444.c2501572247@nixpkgs.nixlore.dev>
In-Reply-To: <306444@nixpkgs.nixlore.dev>
References: <306444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306444#issuecomment-2501572247
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected a failure in `python3Packages.asteroid-filterbanks` to here (291e11d98f56bc4838de6d4563f7b67b14bc313e).

It looks like the propagated build inputs are causing `pytestCheckPhase` to run, where it didn't before.

`asteroid-filterbanks` -> `pre-commit` -> `identify` -> 

```
  dependencies = [
    editdistance-s
    pytestCheckHook
    ukkonen
  ];
```

Edit: proposed fix in #359359
