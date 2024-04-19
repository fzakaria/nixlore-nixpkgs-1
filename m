From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix dotnet executables in darwin sandbox
Date: Fri, 19 Apr 2024 14:31:54 +0000
Message-ID: <290684.c2066711172@nixpkgs.nixlore.dev>
In-Reply-To: <290684@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684#issuecomment-2066711172
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode Ah, thanks. So this pretty much breaks the sandbox w.r.t. dylibs, right?

I’m not actually sure how it works with the sandbox. Does a sandbox rule explicitly denying `/usr/lib/libicucore.A.dylib` prevent it from working?

> > An alternative approach to this would be to make /usr/share/icu available in the sandbox.
> 
> Interestingly, this works:
> 
> ```
>   sandboxProfile = ''
>     (allow file-read* (subpath "/usr/share/icu"))
>   '';
> ```
> 
> But it feels wrong to do this when the dylib isn't explicitly allowed in the sandbox.
> 
> Also this feels more natural:
> 
> ```
>   __impureHostDeps = [
>     "/usr/share/icu/icudt74l.dat"
>     "/usr/share/icu/icutzformat.txt"
>   ];
> ```
> 
> but results in:
> 
> ```
> error: build of '/nix/store/k5plzczxpxh96vfd3kykmndgmm5blcld-foo.drv' on 'ssh-ng://nix@darwin03.nix-community.org' failed: error: derivation '/nix/store/k5plzczxpxh96vfd3kykmndgmm5blcld-foo.drv' requested impure path '/usr/share/icu/icudt74l.dat', but it was not in allowed-impure-host-deps
> ```
> 
> due to:
> 
> ```
> allowed-impure-host-deps = /System/Library /bin/sh /dev /usr/lib
> ```

ICU is upgraded regularly on Darwin. Specifying `/usr/share/icu/icudt74l.dat` would tie the impure dep to the version of ICU shipped on macOS 14. If macOS 15 ships with ICU 75, then sandboxed builds would start failing again.
