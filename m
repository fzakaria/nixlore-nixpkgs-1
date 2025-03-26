From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Wed, 26 Mar 2025 00:07:27 +0000
Message-ID: <392426.c2752806282@nixpkgs.nixlore.dev>
In-Reply-To: <392426@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#issuecomment-2752806282
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have added a --fast option to the test runner, which skips reproducibility tests (which I renamed from the less clear "regression" tests).

Ah, that would be less janky than [my current solution][1].

With the hacky patch, I’m still getting a couple errors on the encrypt tests. I’m not sure why the conversion is failing yet.
```
[...]
correct-restore 100b zeros 3s
correct-restore default options 3s
correct-restore --no-compress 3s
correct-restore --dpi 4s
failing-command --encrypt 1s
  CRITICAL: Conversion from PDF to TIF failed: -

failing-command --encrypt-print-passphrase 1s
  CRITICAL: Conversion from PDF to TIF failed: -

correct-restore --no-erasure-coding 3s
correct-restore --error-correction L 3s
correct-restore --error-correction Q 3s
correct-restore --error-correction H 3s
correct-restore --filename 3s
correct-restore --instructions both 4s
correct-restore --instructions cover 4s
correct-restore --instructions none 3s
correct-restore --note (1) 3s
correct-restore --note (2) 3s
correct-restore --num-copies 3s
correct-restore --page 1s
correct-restore --qr-version 3s
correct-restore --scale 3s
correct-restore --no-shuffle 3s
correct-restore 1K zeros 3s
correct-restore 10K zeros 3s
correct-restore 100K zeros 3s
correct-restore 100b random 3s
correct-restore 1K random 3s
too-fast 10K random 2s, <2^1
correct-restore 10K random 8s
too-fast 50K random 8s, <2^3
correct-restore 50K random 38s
too-fast 50K random 38s, <2^6
correct-restore 1K zeros, self-check 3s
correct-restore 1K random, self-check 3s
2 failures
[...]
```
[1]: https://github.com/NixOS/nixpkgs/pull/392426/files#diff-bda52c1650d4a806279e329288e4d47774f50235a6bf494f12fe31b272314b10
