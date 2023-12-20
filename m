From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-patchelf: add support for __structuredAttrs
Date: Wed, 20 Dec 2023 17:35:19 +0000
Message-ID: <272752.c1864874243@nixpkgs.nixlore.dev>
In-Reply-To: <272752@nixpkgs.nixlore.dev>
References: <272752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272752#issuecomment-1864874243
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil thanks a lot for the detailed instructions! I set up something in [e92f2dc](https://github.com/NixOS/nixpkgs/pull/272752/commits/e92f2dc0d80a3a6dba33039390621cc4799369b5) following your advice. I built `sslmate-agent` with and without `autoPatchelf` to see the difference, and it seems that the only thing which is modified is the interpreter (no `RUNPATH` is set), so I wrote the test in consequence.

If I remove the `autoPatchelf` from the native build inputs of the test, the test fails as expected, so at least it checks that patching happens. However, if I mess a bit with `autoPatchelf` (for example reverting back to before this PR) the test continues to pass, so I'm not entirely convinced this really triggers the code path which checks this new functionality.
