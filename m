From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libossp_uuid: remove invalid ac_cv_va_copy value; fix darwin
Date: Tue, 31 Dec 2024 12:35:30 +0000
Message-ID: <369649.c2566414069@nixpkgs.nixlore.dev>
In-Reply-To: <369649@nixpkgs.nixlore.dev>
References: <369649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369649#issuecomment-2566414069
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if anyone cares here's the relevant parts of the newly generated `config.h` -- note that `HAVE_VA_COPY` is defined and the fallback is `__VA_COPY_USE_C99` which expands to `va_copy`

```c
/* Predefined possible va_copy() implementation (id: ASP) */
#define __VA_COPY_USE_ASP(d, s) do { *(d) = *(s); } while (0)

/* Predefined possible va_copy() implementation (id: ASS) */
#define __VA_COPY_USE_ASS(d, s) do { (d) = (s); } while (0)

/* Predefined possible va_copy() implementation (id: C99) */
#define __VA_COPY_USE_C99(d, s) va_copy((d), (s))

/* Predefined possible va_copy() implementation (id: CPP) */
#define __VA_COPY_USE_CPP(d, s) memcpy((void *)(d), (void *)(s), sizeof(*(s)))

/* Predefined possible va_copy() implementation (id: CPS) */
#define __VA_COPY_USE_CPS(d, s) memcpy((void *)&(d), (void *)&(s), sizeof((s)))

/* Predefined possible va_copy() implementation (id: GCB) */
#define __VA_COPY_USE_GCB(d, s) __builtin_va_copy((d), (s))

/* Predefined possible va_copy() implementation (id: GCH) */
#define __VA_COPY_USE_GCH(d, s) __va_copy((d), (s))

/* Predefined possible va_copy() implementation (id: GCM) */
#define __VA_COPY_USE_GCM(d, s) VA_COPY((d), (s))

/* Define if va_copy() macro exists (and no fallback implementation is
   required) */
#define HAVE_VA_COPY 1

/* Optional va_copy() implementation activation */
#ifndef HAVE_VA_COPY
#define va_copy(d, s) __VA_COPY_USE(d, s)
#endif

/* Define to id of used va_copy() implementation */
#define __VA_COPY_USE __VA_COPY_USE_C99
```

comparing to the previous bad one when `ac_cv_va_copy=yes` only the bottom lines differ:

```c
...
/* Define if va_copy() macro exists (and no fallback implementation is
   required) */
/* #undef HAVE_VA_COPY */

/* Optional va_copy() implementation activation */
#ifndef HAVE_VA_COPY
#define va_copy(d, s) __VA_COPY_USE(d, s)
#endif

/* Define to id of used va_copy() implementation */
#define __VA_COPY_USE __VA_COPY_USE_yes
```

note the that `HAVE_VA_COPY` is not defined and the bogus value `__VA_COPY_USE_yes`
