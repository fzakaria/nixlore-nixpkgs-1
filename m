From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratchet: init at 0.7.0
Date: Sun, 21 Jan 2024 02:15:55 +0000
Message-ID: <282464.c1902479940@nixpkgs.nixlore.dev>
In-Reply-To: <282464@nixpkgs.nixlore.dev>
References: <282464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282464#issuecomment-1902479940
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 282464` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ratchet

checkPhase fails on aarch64-linux due to one of the tests attempting to make a connection to github
```
Running phase: checkPhase
ok      github.com/sethvargo/ratchet/command    0.043s
ok      github.com/sethvargo/ratchet/internal/atomic    0.033s
ok      github.com/sethvargo/ratchet/parser     0.058s
--- FAIL: TestResolve (0.00s)
    --- FAIL: TestResolve/path (0.02s)
        actions_test.go:45: failed to get commit sha: Get "https://api.github.com/repos/github/codeql-action/commits/v1": dial tcp: lookup api.github.com on [::1]:53: read udp [::1]:53089>
    --- FAIL: TestResolve/default (0.02s)
        actions_test.go:45: failed to get commit sha: Get "https://api.github.com/repos/actions/checkout/commits/v3": dial tcp: lookup api.github.com on [::1]:53: read udp [::1]:53089->[:>
FAIL
FAIL    github.com/sethvargo/ratchet/resolver   0.069s
FAIL
```
