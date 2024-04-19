From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix dotnet executables in darwin sandbox
Date: Fri, 19 Apr 2024 17:00:04 +0000
Message-ID: <290684.c2066951980@nixpkgs.nixlore.dev>
In-Reply-To: <290684@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684#issuecomment-2066951980
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m not actually sure how it works with the sandbox. Does a sandbox rule explicitly denying /usr/lib/libicucore.A.dylib prevent it from working?

No, denying it, or even all of /usr/lib doesn't stop the dylibs from loading.

I did notice that setting `DYLD_SHARED_REGION=private` still works outside of the sandbox, but in the sandbox results in:

```
dyld[67495]: dyld private shared cache could not be found
```

I get the same error outside the sandbox if I set `DYLD_SHARED_CACHE_DIR` to an empty dir.

> ICU is upgraded regularly on Darwin. Specifying /usr/share/icu/icudt74l.dat would tie the impure dep to the version of ICU shipped on macOS 14. If macOS 15 ships with ICU 75, then sandboxed builds would start failing again.

Sure, I just wasn't sure how flexible `__impureHostDeps` was with subpaths or wildcards, so that's what I used as a test.  I just thought it was interesting that `sandboxProfile` can seemingly bypass `allowed-impure-host-deps`.  I guess that's a darwin-specific limitation.
