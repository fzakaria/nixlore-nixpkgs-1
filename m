From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 26 Mar 2025 06:07:01 +0000
Message-ID: <362414.c2753336042@nixpkgs.nixlore.dev>
In-Reply-To: <362414@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#issuecomment-2753336042
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, looking through the bazel 8.1.1 source code to see what `rules_cc` they use ... I only see references to somewhat ancient ones (also not sure with is implicitly used when bazel is run on a project)

```bash
bazel[release-8.1.1]$ rg rules_cc.*version
src/MODULE.tools:bazel_dep(name = "rules_cc", version = "0.0.17")
src/test/py/bazel/bazel_windows_test.py:            'bazel_dep(name = "rules_cc", version = "0.0.12")',
src/test/py/bazel/launcher_test.py:            'bazel_dep(name = "rules_cc", version = "0.0.12")',
src/test/py/bazel/testdata/runfiles_test/MODULE.bazel.mock:bazel_dep(name = "rules_cc", version = "0.0.9")
src/test/py/bazel/bazel_windows_cpp_test.py:            'bazel_dep(name = "rules_cc", version = "0.0.12")',
site/en/external/module.md:bazel_dep(name = "rules_cc", version = "0.0.1")
site/en/external/overview.md:bazel_dep(name = "rules_cc", version = "0.0.1")
MODULE.bazel:bazel_dep(name = "rules_cc", version = "0.0.17")
```

... not sure if my suggestion to upgrade `rules_cc` to something newer than 0.1.1 is feasible if it is so far off.
