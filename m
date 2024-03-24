From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 1.18.0 -> 1.18.1
Date: Sun, 24 Mar 2024 21:20:03 +0000
Message-ID: <298608.r1956656897@nixpkgs.nixlore.dev>
In-Reply-To: <298608@nixpkgs.nixlore.dev>
References: <298608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298608#pullrequestreview-1956656897
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I see that build and tests are failing, I think it's trivial to fix (because of a failing test).
Do you think you could exclude this test so tests would be green?

```
failures:
    modules::aws::tests::expiration_date_set_from_file
test result: FAILED. 1041 passed; 1 failed; 32 ignored; 0 measured; 0 filtered out; finished in 155.11s
error: test failed, to rerun pass `--lib`
error: builder for '/nix/store/sc9cd7wxyypx0ib188f5l54vlpdm8kks-starship-1.18.1.drv' failed with exit code 101;
       last 10 log lines:
       > time is not in range: Some("on \u{1b}[1;33m☁\u{fe0f}  astronauts (ap-northeast-2) [29m51s] \u{1b}[0m")
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     modules::aws::tests::expiration_date_set_from_file
       >
       > test result: FAILED. 1041 passed; 1 failed; 32 ignored; 0 measured; 0 filtered out; finished in 155.11s
       >
       > error: test failed, to rerun pass `--lib`
```
