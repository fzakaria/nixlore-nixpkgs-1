From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Thu, 10 Apr 2025 12:02:45 +0000
Message-ID: <397658.c2792512797@nixpkgs.nixlore.dev>
In-Reply-To: <397658@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#issuecomment-2792512797
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of writing the latest HEAD is targeted due to pending changes in the build instructions. I'll consider waiting for the next release before marking as ready.

However, build fails due to cvode API errors:
```
       > /build/source/native/src/cswrapper/cswrapper.c:554:52: error: passing argument 4 of ‘CVode’ from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
       >   554 |         int flag = CVode(m->cvode_mem, tout, m->x, &tret, CV_NORMAL);
       >       |                                                    ^~~~~
       >       |                                                    |
       >       |                                                    int *
       > /nix/store/0df8j09xr0pxpp7kyh9cbpijn0004wwc-sundials-5.3.0/include/cvode/cvode.h:179:40: note: expected ‘sunrealtype *’ {aka ‘double *’} but argument is of type ‘int *’
       >   179 |                           sunrealtype* tret, int itask);
       >       |                           ~~~~~~~~~~~~~^~~~
```

Perhaps an incorrect rebase upon the Sundial changes, or I'm not overriding the source correctly to lower the version.
