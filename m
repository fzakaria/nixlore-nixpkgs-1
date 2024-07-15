From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.finetuning-scheduler: init at 2.3.3
Date: Mon, 15 Jul 2024 01:54:37 +0000
Message-ID: <318695.c2227587450@nixpkgs.nixlore.dev>
In-Reply-To: <318695@nixpkgs.nixlore.dev>
References: <318695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318695#issuecomment-2227587450
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regarding aarch64-linux
```
E               assert (True, True, ...678, 0.688296) == (True, True, ...678, 0.688297)
E                 
E                 At index 5 diff: 0.688296 != 0.688297
```
```
       > =========================== short test summary info ============================
       > FAILED tests/test_finetuning_scheduler_callback.py::test_fts_frozen_bn_track_running_stats[frozen_bn_track] - assert (True, False,...678, 0.688296) == (True, False,...678, 0.688297)
       > FAILED tests/test_finetuning_scheduler_callback.py::test_fts_frozen_bn_track_running_stats[no_frozen_bn_track] - assert (True, True, ...678, 0.688296) == (True, True, ...678, 0.688297)
       > ===== 2 failed, 118 passed, 43 skipped, 513 warnings in 348.62s (0:05:48) ======
```

It looks like these tests should be disabled.
