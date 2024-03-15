From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.robomachine: normalize pname
Date: Fri, 15 Mar 2024 02:53:00 +0000
Message-ID: <294823.c1998849439@nixpkgs.nixlore.dev>
In-Reply-To: <294823@nixpkgs.nixlore.dev>
References: <294823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294823#issuecomment-1998849439
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the build because `pythonRelaxDepsHook` is case sensitive:
```
Checking runtime dependencies for RoboMachine-0.10.0-py3-none-any.whl
  - pyparsing==2.4.7 not satisfied by version 3.1.1
  - argparse not installed
```
It works on 3f61120136fcd9410fc5b829c583325193623909 but is broken on 49fab3d8d48c.
