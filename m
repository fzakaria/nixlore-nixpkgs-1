From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.sentry-sdk_2: 2.10.0 -> 2.11.0
Date: Sat, 27 Jul 2024 14:40:43 +0000
Message-ID: <329694.c2254167099@nixpkgs.nixlore.dev>
In-Reply-To: <329694@nixpkgs.nixlore.dev>
References: <329694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329694#issuecomment-2254167099
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from the aarch64-darwin builder:
```
____________________________ test_profile_captured _____________________________
[gw0] darwin -- Python 3.12.4 /nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4/bin/python3.12
sentry_init = <function sentry_init.<locals>.inner at 0x105c23f60>
capture_envelopes = <function capture_envelopes.<locals>.inner at 0x105c8c040>
teardown_profiling = None
    @pytest.mark.forked
    def test_profile_captured(
        sentry_init,
        capture_envelopes,
        teardown_profiling,
    ):
        sentry_init(
            traces_sample_rate=1.0,
            _experiments={"profiles_sample_rate": 1.0},
        )
    
        envelopes = capture_envelopes()
    
        with start_transaction(name="profiling"):
            time.sleep(0.05)
    
        items = defaultdict(list)
        for envelope in envelopes:
            for item in envelope.items:
                items[item.type].append(item)
    
        assert len(items["transaction"]) == 1
>       assert len(items["profile"]) == 1
E       assert 0 == 1
E        +  where 0 = len([])
```
Seems to be timing related, i think the test can be disabled as "flaky"
