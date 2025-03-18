From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spider: init at 2.33.11
Date: Tue, 18 Mar 2025 13:04:38 +0000
Message-ID: <389848.c2733148752@nixpkgs.nixlore.dev>
In-Reply-To: <389848@nixpkgs.nixlore.dev>
References: <389848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389848#issuecomment-2733148752
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I keep getting those failures on the darwin community builders:
```
test website::test_link_duplicates ... FAILED
test website::test_crawl_subscription ... FAILED
test website::test_crawl_budget ... FAILED
test website::not_crawl_blacklist ... FAILED

failures:

---- website::test_link_duplicates stdout ----

thread 'website::test_link_duplicates' panicked at /private/tmp/nix-build-spider-2.33.11.drv-0/spider-2.33.11-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.

---- website::test_crawl_subscription stdout ----

thread 'website::test_crawl_subscription' panicked at /private/tmp/nix-build-spider-2.33.11.drv-0/spider-2.33.11-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- website::test_crawl_budget stdout ----

thread 'website::test_crawl_budget' panicked at /private/tmp/nix-build-spider-2.33.11.drv-0/spider-2.33.11-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.

---- website::not_crawl_blacklist stdout ----

thread 'website::not_crawl_blacklist' panicked at /private/tmp/nix-build-spider-2.33.11.drv-0/spider-2.33.11-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.


failures:
    website::not_crawl_blacklist
    website::test_crawl_budget
    website::test_crawl_subscription
    website::test_link_duplicates

test result: FAILED. 21 passed; 4 failed; 0 ignored; 0 measured; 8 filtered out; finished in 0.01s
```

I tried to add `__darwinAllowLocalNetworking = true;` but it doesn't seem to help. Are you building it with the sandbox disabled?
