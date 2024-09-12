From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add option typesHashMaxSize
Date: Thu, 12 Sep 2024 18:46:31 +0000
Message-ID: <341072.r2301112728@nixpkgs.nixlore.dev>
In-Reply-To: <341072@nixpkgs.nixlore.dev>
References: <341072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341072#pullrequestreview-2301112728
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I played a bit around with this.
If set to 1024:
```
vm-test-run-nginx> subtest: check optimal size of types_hash
vm-test-run-nginx> webserver: must fail: journalctl --unit nginx --grep 'could not build optimal types_hash'
vm-test-run-nginx> Test "check optimal size of types_hash" failed with error: "command `journalctl --unit nginx --grep 'could not build optimal types_hash'` unexpectedly succeeded"
```

if set to 4096, it passes.

if set to 16400, it passes.


How did you arrive at `2688`? Is there any way to test for the max_size being too big? (assuming there is a performance penalty for that)
