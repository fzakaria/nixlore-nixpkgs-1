From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: prevent propagating inputs
Date: Sat, 30 Mar 2024 08:53:01 +0000
Message-ID: <300186.c2027979933@nixpkgs.nixlore.dev>
In-Reply-To: <300186@nixpkgs.nixlore.dev>
References: <300186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300186#issuecomment-2027979933
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this doesn't work because the wrapper is removed as a result of this. I am not sure why that's not the case for `pre-commit`.

This results in the following error:
```
% aws
Traceback (most recent call last):
  File "/nix/store/axvbi3psfic4k1qnxvvls0n9izf799cq-awscli2-2.13.33/bin/aws", line 19, in <module>
    import awscli.clidriver
ModuleNotFoundError: No module named 'awscli'
```
