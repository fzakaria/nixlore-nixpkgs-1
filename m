From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-binary-wrapper: add cc to propagatedBuildInputs
Date: Fri, 07 Jun 2024 16:00:32 +0000
Message-ID: <311794.c2155121049@nixpkgs.nixlore.dev>
In-Reply-To: <311794@nixpkgs.nixlore.dev>
References: <311794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311794#issuecomment-2155121049
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally ran into the error which necessitated this change: while cross-building a perl-env for FreeBSD:

```
clang: error: unable to execute command: Executable "ld" doesn't exist!
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```

This seems to be because perl's buildEnv explicitly includes makeBinaryWrapper but buildEnv uses runCommand (not runCommandCC). What should be the correct fix in this case?
