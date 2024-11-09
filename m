From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.radish-bdd: fix missing yaml dependency
Date: Sat, 09 Nov 2024 17:01:05 +0000
Message-ID: <353167.c2466297621@nixpkgs.nixlore.dev>
In-Reply-To: <353167@nixpkgs.nixlore.dev>
References: <353167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353167#issuecomment-2466297621
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the exploratory test with this version:
```
/nix/store/lyv6m9y4bi8cc5sls1k1gvbqh6dxmyvq-python3.12-radish-bdd-0.17.1/bin/radish-test matches -b radish tests/radish-matches.yml
Testing sentences from tests/radish-matches.yml:
>> STEP "Given I have the number 5" SHOULD MATCH have_number    ✔
>> STEP "When I sum them" SHOULD MATCH sum_numbers    ✔
>> STEP "When I sum them" SHOULD NOT MATCH have_number    ✔
>> STEP "When I divide them" SHOULD NOT MATCH ANY    ✔
>> STEP "When I divide them" SHOULD NOT MATCH sum_numbers    ✔
>> STEP "Then I expect the result to be 8" SHOULD MATCH expect_result    ✔

6 sentences (6 passed)
Covered 3 of 3 step implementations
```

and

```
/nix/store/lyv6m9y4bi8cc5sls1k1gvbqh6dxmyvq-python3.12-radish-bdd-0.17.1/bin/radish -b radish features/SumNumbers.feature 

/nix/store/lyv6m9y4bi8cc5sls1k1gvbqh6dxmyvq-python3.12-radish-bdd-0.17.1/lib/python3.12/site-packages/radish/extensions/time_recorder.py:36: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
  feature.starttime = datetime.utcnow()
Feature: Test summing numbers  # features/SumNumbers.feature
    In order to test the basic
    features of radish I test
    to sum numbers.
/nix/store/lyv6m9y4bi8cc5sls1k1gvbqh6dxmyvq-python3.12-radish-bdd-0.17.1/lib/python3.12/site-packages/radish/extensions/time_recorder.py:42: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
  scenario.starttime = datetime.utcnow()

 ....

1 features (1 passed)
2 scenarios (2 passed)
9 steps (9 passed)
Run 1731171431 finished within a moment
```

I guess i need to fix the DeprecationWarning at some point upstream :see_no_evil:
