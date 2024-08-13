From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 24.06.2 -> 24.06.3, rust 1.80 fix
Date: Tue, 13 Aug 2024 06:15:02 +0000
Message-ID: <333602.c2285417074@nixpkgs.nixlore.dev>
In-Reply-To: <333602@nixpkgs.nixlore.dev>
References: <333602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333602#issuecomment-2285417074
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!
I'm pretty sure they're not related to either the update or the change unfortunately :(


I've had a second look at the second failed test and it looks like they're using millisecond timestamps in the database, so if the test creation and update all happened within the same millisecond on the server that'd fail the test. I think that's what the community builder has hit here, and that'd explain why my slower machine cannot reproduce as the test takes ~10-20ms to runs here that laptop is an order of magnitude slower than recent hardware (since it's just part of the test probably a couple times faster might be enough, I don't know)

Anyway, I feel no responsibility to actually try to figure out how to best fix these tests; especially since I'm afraid the later "test runs in less than 1ms" might affect other tests (all tests in media check?), so I'll leave that to upstream...

And for now, I've just disabled these two tests through `checkFlags`... We can add more if any pop up.
```
anki-sync-server> test result: ok. 289 passed; 0 failed; 0 ignored; 0 measured; 2 filtered out; finished in 1.07s
```

By the way, this made me notice both anki and anki-sync-server run the same (lib) tests as most of the tests are there; anki-sync-server itself has no (cargo) test:
```
     Running unittests main.rs (target/debug/deps/anki_sync_server-6fe8ec7a9a27965e)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
```

That's probably not a problem (more chance to notice flaky tests, yay?), and if anki-sync-server ever does adds tests it's probably overkill to disable them here as I definitely won't notice, so leaving it at that.

And now, back to work; enough getting side-tracked for today. Will reply tomorrow if there is anything else to fix, that'll leave ofborg time to run the test.
