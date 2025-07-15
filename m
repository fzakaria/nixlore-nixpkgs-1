From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: fix with structured attrs
Date: Tue, 15 Jul 2025 22:33:09 +0000
Message-ID: <425529.c3075950585@nixpkgs.nixlore.dev>
In-Reply-To: <425529@nixpkgs.nixlore.dev>
References: <425529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425529#issuecomment-3075950585
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did you confirm that is solves your font issue ?

Yep, basically rolling back to how it was makes the JDK usable (aka no changes from this PR at all):
```
...
separateDebugInfo = false;
__structuredAttrs = false;
BOOT_JDK = jdk.home;
# run `git log -1 --pretty=%ct` in jdk repo for new value on update
SOURCE_DATE_EPOCH = 1726275531;
...
  ```
  > Sometimes mixing font cache from stable with fontconfig from unstable fails, could it be the issue here ?
  
I only use nixos-unstable flake, so mixing channels is not possible.
However, I don't use jetbrains stuff from nixpkgs as-is -- some tweaks are applied via overlays, and that might have introduced errors.

LLM mentions that the `configureFlags` change is suspicious:
 ```
 The line `configureFlags=( "''{configureFlags[@]/
configureFlag}" )` is incorrect for removing array elements. This syntax performs pattern substitution *within* each array element rather than removing the element itself.
```
I don't have any mental energy to check if it makes sense right now
