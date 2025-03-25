From: "JumpIn-Git" <JumpIn-Git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fishPlugins.pure
Date: Tue, 25 Mar 2025 15:54:13 +0000
Message-ID: <393104.c2751742187@nixpkgs.nixlore.dev>
In-Reply-To: <393104@nixpkgs.nixlore.dev>
References: <393104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393104#issuecomment-2751742187
X-GitHub-Login: JumpIn-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> well, we can leave this open for tracking since others might report this here as well, or we could possibly patch this on our side which might be necessary since the repo has been inactive for a year.

For now, I will just disable checks:
```
    (pure.overrideAttrs {
      nativeCheckInputs = [];
      checkPlugins = [];
      checkPhase = "";
    })
```
this worked.

The options are to wait for a fix (repo and issues are quite inactive) or remove this check that doesnt work, some other checks are also removed in the original checkPhase
