From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python3Packages.setuptoolsBuildHook:_deprecate_?= =?utf-8?q?=F0=9F=91=8B?=
Date: Sat, 10 May 2025 07:32:47 +0000
Message-ID: <405745.c2868584028@nixpkgs.nixlore.dev>
In-Reply-To: <405745@nixpkgs.nixlore.dev>
References: <405745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405745#issuecomment-2868584028
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wolfgangwalther Do you think it’s a wise idea to add a check
> that allows certain kinds of warnings through?

I wouldn't go that route. That would probably become complicated - and not immediately clear to users, why some warnings are OK and others are not.

> Or is there another way we should approach it?

I think you actually want CI to break here. The approach for deprecation should be:
- Remove all users of X in nixpkgs
- Deprecate X via warning for downstream users
- Eventually, remove X.

This means, that once you deprecate something, nixpkgs should already not use it anymore. Or put differently: There is not really something like "deprecation *in* nixpkgs".

In this case, it looks like `setuptoolsBuildHook` is only used in a handful of places in nixpkgs right now. So it should be rather simple to migrate the existing users, and *then* add the warning?

This then has the benefit that people are blocked from adding this again inside nixpkgs.
