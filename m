From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentype-sanitizer: 9.1.0 -> 9.2.0
Date: Fri, 01 Nov 2024 07:34:18 +0000
Message-ID: <352739.r2409612249@nixpkgs.nixlore.dev>
In-Reply-To: <352739@nixpkgs.nixlore.dev>
References: <352739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352739#pullrequestreview-2409612249
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The failure in `python3Packages.notobuilder` is due to a failure building `python3Packages.diffenator2`, which is due to:
```
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for diffenator2-0.4.5-py3-none-any.whl
       >   - youseedee<0.6.0,>=0.5.0 not satisfied by version 0.6.0
```
Fails the same way on master. So not related to this PR. Probably just an untested version bump of `python3Packages.youseedee` got merged.

Reviewed-by: danc86 <danc86@users.noreply.github.com>
