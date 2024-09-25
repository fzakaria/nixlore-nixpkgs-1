From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cython_0: 0.29.36 -> 0.29.37
Date: Wed, 25 Sep 2024 05:42:44 +0000
Message-ID: <341644.c2373073492@nixpkgs.nixlore.dev>
In-Reply-To: <341644@nixpkgs.nixlore.dev>
References: <341644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341644#issuecomment-2373073492
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes a build issue with spaCy on Python 3.12:

```
spacy> spacy/matcher/levenshtein.c: In function ‘__pyx_f_5spacy_7matcher_11levenshtein_levenshtein’:
spacy> spacy/matcher/levenshtein.c:1177:32: error: ‘_PyCFrame’ has no member named ‘use_tracing’
spacy>  1177 |      (unlikely((tstate)->cframe->use_tracing) &&\
spacy>       |                                ^~
spacy> spacy/matcher/levenshtein.c:965:43: note: in definition of macro ‘unlikely’
spacy>   965 |   #define unlikely(x) __builtin_expect(!!(x), 0)
spacy>       |                                           ^
spacy> spacy/matcher/levenshtein.c:1216:15: note: in expansion of macro ‘__Pyx_IsTracing’
spacy>  1216 |           if (__Pyx_IsTracing(tstate, 1, 1)) {\
spacy>       |               ^~~~~~~~~~~~~~~
spacy> spacy/matcher/levenshtein.c:1767:3: note: in expansion of macro ‘__Pyx_TraceCall’
spacy>  1767 |   __Pyx_TraceCall("levenshtein", __pyx_f[0], 14, 0, __PYX_ERR(0, 14, __pyx_L1_error));
```
