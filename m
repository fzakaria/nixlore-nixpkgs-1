From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vgm2x: 0-unstable-2024-06-18 -> 0-unstable-2024-11-17
Date: Sun, 08 Dec 2024 17:58:01 +0000
Message-ID: <360009.c2526292260@nixpkgs.nixlore.dev>
In-Reply-To: <360009@nixpkgs.nixlore.dev>
References: <360009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360009#issuecomment-2526292260
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       >                         char rpath[PATH_MAX]; // FIXME: maybe allocate new string instead?
       >                                    ^
       > vgm2x.c:141:14: error: use of undeclared identifier 'PATH_MAX'
       >         char fmfile[PATH_MAX];
       >                     ^
       > vgm2x.c:288:22: error: use of undeclared identifier 'PATH_MAX'
       >                 char writable_path[PATH_MAX];
       >                                    ^
       > vgm2x.c:304:56: warning: format specifies type 'unsigned long' but the argument has type 'zip_uint64_t' (aka 'unsigned long long') [-Wformat]
       >                                         fprintf(stderr, "Could not allocate %lu bytes\n", st.size);
       >                                                                             ~~~           ^~~~~~~
       >                                                                             %llu
       > vgm2x.c:314:61: warning: format specifies type 'unsigned long' but the argument has type 'zip_uint64_t' (aka 'unsigned long long') [-Wformat]
       >                                         fprintf(stderr, "Could not read %lu bytes from zip\n", st.size);
       >                                                                         ~~~                    ^~~~~~~
       >                                                                         %llu
       > vgm2x.c:329:15: error: use of undeclared identifier 'PATH_MAX'
       >                                 char base[PATH_MAX];
       >                                           ^
       > vgm2x.c:353:13: error: use of undeclared identifier 'PATH_MAX'
       >                 char base[PATH_MAX];
       >                           ^
       > 2 warnings and 5 errors generated.
       > make: *** [Makefile:22: vgm2x.o] Error 1
       > make: *** Waiting for unfinished jobs....
```
