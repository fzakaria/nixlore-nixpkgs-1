From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gsl, with gcc.arch and gcc.tune set to icelake-client
Date: Mon, 16 Dec 2024 12:55:50 +0000
Message-ID: <362759.c2545563152@nixpkgs.nixlore.dev>
In-Reply-To: <362759@nixpkgs.nixlore.dev>
References: <362759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362759#issuecomment-2545563152
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity, I tried this on `znver3` arch and could not reproduce. Judging from the logs, this is a slight floating-point error. I guess it could be some sort of `avx512` miscompilation, which leads to the observed error?`gsl_spmatrix_complex_float_scale_rows` does basic floating-point multiplication, which the compiler might be auto-vectorizing. Sadly, I don't have an avx512 capable cpu to debug this on.
