From: "ehamberg" <ehamberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [23.11] changedetection-io: 0.45.3 -> 0.45.9
Date: Thu, 25 Jan 2024 09:02:00 +0000
Message-ID: <276971.c1909697628@nixpkgs.nixlore.dev>
In-Reply-To: <276971@nixpkgs.nixlore.dev>
References: <276971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276971#issuecomment-1909697628
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build on my 23.11 server, due to a test in `jq` failing:

```
error: builder for '/nix/store/lfj1q9pp4cl7gp3nqif9skhyi2ynks33-python3.11-jq-1.5.0.drv' failed with exit code 1;
       last 10 log lines:
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       >
       > >   raise ValueError(u"parse error: " + message)
       > E   ValueError: parse error: Invalid string: control characters from U+0000 through U+001F must be escaped at line 1, column 5
       >
       > jq.pyx:391: ValueError
       > =========================== short test summary info ============================
       > FAILED tests/jq_tests.py::TestJvToPython::test_given_json_text_then_strings_containing_null_characters_are_preserved - ValueError: pars…
       > ========================= 1 failed, 64 passed in 0.25s =========================
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 1549: pop_var_context: head of shell_variables not a function cont…
       For full logs, run 'nix log /nix/store/lfj1q9pp4cl7gp3nqif9skhyi2ynks33-python3.11-jq-1.5.0.drv'.
error: 1 dependencies of derivation '/nix/store/9p5msnvch61cbx7bhsc2bx72ah482d6b-changedetection-io-0.45.9.drv' failed to build
building '/nix/store/cda6xcdsc7xvq2fc85d2nz36hd6rcz1f-nixos-container.drv'...
error: 1 dependencies of derivation '/nix/store/zz14bp9my9dyl9bkk9qz87hzj9hxj7za-unit-changedetection-io.service.drv' failed to build
```
