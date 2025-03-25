From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {llvm,triton-llvm}: fix nondeterministic hang
Date: Tue, 25 Mar 2025 03:03:52 +0000
Message-ID: <392651.c2749934947@nixpkgs.nixlore.dev>
In-Reply-To: <392651@nixpkgs.nixlore.dev>
References: <392651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392651#issuecomment-2749934947
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the other thing is it might not be a bad idea to investigate into what exactly triggers this. 

Thanks for the tip. It turns out the lit test was a red herring as the `REQUIRES` already correctly disables the test (!).

```python
# REQUIRES:  less-than-4-cpu-cores-in-parallel
```

The real cause is a random hang in loading the configuration `llvm/test/tools/llvm-exegesis/lit.local.cfg` before the tests are even ran (see https://github.com/llvm/llvm-project/pull/132861).
