From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Thu, 10 Apr 2025 14:10:04 +0000
Message-ID: <397658.r2756438891@nixpkgs.nixlore.dev>
In-Reply-To: <397658@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#pullrequestreview-2756438891
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few more comments on the commits of the PR: Always make sure the PR has the following commits:
```
maintainers.tmplt: fix email and name
rpclib: init at 2.3.0
python312Packages.fmpy: init at <fill this>
```
I'd let go of the sundials commit, and put all the overriding details inside the `fmpy` expression. Note how I use `python312Packages.fmpy` and not `python3Packages.fmpy` - the later is not an attribute directly built by Hydra, and hence the PR does not trigger an ofborg build of it automatically.
