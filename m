From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtracefs: remove unused valgrind
Date: Tue, 03 Jun 2025 14:53:27 +0000
Message-ID: <410769.r2892858853@nixpkgs.nixlore.dev>
In-Reply-To: <410769@nixpkgs.nixlore.dev>
References: <410769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410769#pullrequestreview-2892858853
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think there is some problem.

`meson test --wrapper=valgrind` takes 0.6 seconds when running as a part of `nix build` and 38 seconds when I run the same command manually. When I add `--verbose` to `mesonCheckFlags`, I see the following line in the output:

```

     CUnit - A unit testing framework for C - Version 2.1-3
     http://cunit.sourceforge.net/


WARNING - Suite initialization failed for 'tracefs library'.

Run Summary:    Type  Total    Ran Passed Failed Inactive
              suites      1      0    n/a      1        0
```

I don't have much time right now to investigate it. If needed, I can try to look at that later.
