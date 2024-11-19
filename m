From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.avro (test timeout)
Date: Tue, 19 Nov 2024 07:13:50 +0000
Message-ID: <357172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357172
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Labeled as "reproducible builds" because this is a timing/performance dependent bug. Builds must reproduce on CPUs of any speed.

## Steps To Reproduce

1. build `python312Packages.avro`

## Build log

Build Log
```
=================================== FAILURES ===================================
[31m[1m_________________________ TestBench.test_minimum_speed _________________________[0m

self = <avro.test.test_bench.TestBench testMethod=test_minimum_speed>

    def test_minimum_speed(self) -> None:
        with tempfile.NamedTemporaryFile(suffix="avr") as temp_:
            pass
        temp = Path(temp_.name)
>       self.assertLess(
            time_writes(temp, NUMBER_OF_TESTS),
            MAX_WRITE_SECONDS,
            f"Took longer than {MAX_WRITE_SECONDS} second(s) to write the test file with {NUMBER_OF_TESTS} values.",
        )
[1m[31mE       AssertionError: 3.3789629240054637 not less than 3 : Took longer than 3 second(s) to write the test file with 10000 values.[0m

[1m[31mavro/test/test_bench.py[0m:66: AssertionError
```
## Metadata

doesn't matter

## Notify maintainers

@zimbatm

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357172
