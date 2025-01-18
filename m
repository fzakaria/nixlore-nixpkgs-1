From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.llama-cpp-python: enable for Darwin
Date: Sat, 18 Jan 2025 16:42:14 +0000
Message-ID: <374698.c2599781624@nixpkgs.nixlore.dev>
In-Reply-To: <374698@nixpkgs.nixlore.dev>
References: <374698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374698#issuecomment-2599781624
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I've tried to rebuild with sandbox=true and sandbox=relaxed. It passed. I also tried to run nixpkgs-review against this PR. It passed. (The full command I tried is: `nixpkgs-review pr 374698 --build-args '--argstr sandbox true --rebuild' --eval local`.)

Here is the log output from nixpkgs-review environment for the package.

```
Executing pytestCheckPhase
[1m============================= test session starts ==============================[0m
platform darwin -- Python 3.13.1, pytest-8.3.3, pluggy-1.5.0
rootdir: /private/tmp/nix-build-python3.13-llama-cpp-python-0.3.5.drv-0/source
configfile: pyproject.toml
testpaths: tests
[1mcollecting ... [0m[1m
collecting 4 items                                                             [0m[1m
collected 10 items / 2 deselected / 8 selected                                 [0m

tests/test_llama.py [32m.[0m[32m.[0m[32m                                                   [ 25%][0m
tests/test_llama_chat_format.py [32m.[0m[32m.[0m[32m                                       [ 50%][0m
tests/test_llama_grammar.py [32m.[0m[32m.[0m[32m.[0m[32m                                          [ 87%][0m
tests/test_llama_speculative.py [32m.[0m[32m                                        [100%][0m

[32m======================= [32m[1m8 passed[0m, [33m2 deselected[0m[32m in 8.58s[0m[32m ========================[0m
Finished executing pytestCheckPhase

```

Do you have a log for the failure that I could check? Thanks.

---

Note: the segfault message from the comment suggests that it happens when calling to `llama_load_model_from_file` from `llama-cpp` library. Do you by chance have a core dump / traceback for the segfault? You may find it in Console.app if you have access to it.
