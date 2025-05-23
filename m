From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cc-wrapper: add support for `strictflexarrays1` & `strictflexarrays3` hardening flags
Date: Fri, 23 May 2025 03:37:35 +0000
Message-ID: <400408.r2862310518@nixpkgs.nixlore.dev>
In-Reply-To: <400408@nixpkgs.nixlore.dev>
References: <400408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400408#pullrequestreview-2862310518
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to test this with the expression:
```
nix-build --expr 'with import ./. { }; let inherit (tests) hardeningFlags hardeningFlags-clang hardeningFlags-gcc; f = v: let r = builtins.tryEval v.outPath or null; in if r.success then v else null; vs = lib.flatten (map builtins.attrValues [ hardeningFlags hardeningFlags-clang hardeningFlags-gcc ]); evald = lib.filter (v: v != null && lib.isDerivation v) (map f vs); in evald' --keep-going
```
This calls and runs all the tests in `tests.hardeningFlags`, `tests.hardeningFlags-clang`, and `tests.hardeningFlags-gcc`.

I get many failures.
<pre>
error: build of '/nix/store/02d9xk9phzxsd7bsw6ckmvrw076n4a6p-test-relROExplicitEnabled.drv', '/nix/store/0fypyjdf3b0yygxhaiqjv538fanyxr2q-test-fortify3EnabledEnvEnablesFortify1.drv', '/nix/store/12smdx2xmfh4h85whbkwfg67lz121sbp-test-fortify1ExplicitDisabledCmdlineEnabled.drv', '/nix/store/187vl8qg9nahsw43f4d0k8i0az24ia3n-test-fortify3ExplicitDisabledDoesntDisableFortify.drv', '/nix/store/2178km0b6wi32z5qx353y7k4axhj47dx-test-sfa3explicitDisabledDoesntDisableSfa1.drv', '/nix/store/2dsdy611sg64ww3bl0yy9l0g4fznnwlz-test-fortifyExplicitEnabled.drv', '/nix/store/3yjf21cr4jh07fiqgqdgrfh9a8cpa4kx-test-stackProtectorReenabledEnv.drv', '/nix/store/44kz1hdr8l6j1f8hi1nqy5mmjml23997-test-sfa3explicitEnabledProtectsDefLen1.drv', '/nix/store/471j6pdkjp1x0sx8d8syx5vjnn0dymfz-test-fortify3StdenvUnsuppDoesntUnsuppFortify1.drv', '/nix/store/6dvqjbc6n0bpnvl39c25vi1199r9f079-test-sfa3explicitEnabledProtectsDefLen1.drv', '/nix/store/6f52i0hbq7nc8xhrch52lxpf2fpf58na-test-stackProtectorReenabledEnv.drv', '/nix/store/8qig3dfnd5xvzdb53p96fidry15zm46q-test-stackProtectorExplicitEnabled.drv', '/nix/store/91l26mbn9wigxhay04mfwqp5nwi9casl-test-pieExplicitEnabled.drv', '/nix/store/9brgyhzvrrdi7zknm5dqv6bnwhvpsz5j-test-fortify1ExplicitEnabledCmdlineDisabled.drv', '/nix/store/9kjkfnc19pk96nxm0nk0w15xybybf0l7-test-fortify1ExplicitEnabledCmdlineDisabled.drv', '/nix/store/9krm5fxhcbk9jp7n5gm7k5hjg3ay37vr-test-sfa3EnabledEnvEnablesSfa1.drv', '/nix/store/9nm2khnrc84vavz0j3lanqvk7fh33bcd-test-fortifyExplicitEnabled.drv', '/nix/store/ab0bgp03km1b165bcww12as3ialjwf5p-test-fortify3ExplicitDisabledDoesntDisableFortify.drv', '/nix/store/b8ijn0y57h810z8xvsppmmg3ih0s3yls-test-fortify3EnabledEnvEnablesFortify1.drv', '/nix/store/ca39j7mx5gs6b0q2p06z36k8pp36lby6-test-fortify3ExplicitEnabled.drv', '/nix/store/czxxsz7bcq7f31s4mpx849773qk5z1sr-test-bindNowExplicitEnabled.drv', '/nix/store/d6fy5a79ikkibnvp1mdl5da79ncqd3bi-test-stackProtectorReenabledFromAllEnv.drv', '/nix/store/gbh9ycrnzjyi6q5kg8g9jf0a1qr17c6q-test-bindNowExplicitEnabled.drv', '/nix/store/gc5hbpad75pfzgr29rkl9pp2h5cdfnij-test-pieExplicitEnabledStructuredAttrs.drv', '/nix/store/gm0rm5fhyx24zpa1ig2dwsl8mfjv16dd-test-pieExplicitEnabledStructuredAttrs.drv', '/nix/store/hyngdz68zsz1i592ii47ym9sgcp7hfp1-test-sfa3EnabledEnvEnablesSfa1.drv', '/nix/store/j5742w0nfbdkl3wq05i36ry5qkkp82a0-test-stackProtectorReenabledFromAllEnv.drv', '/nix/store/jlwxshk6igm84j2ffmgzq9av902l375q-test-stackProtectorExplicitEnabled.drv', '/nix/store/pl8m71rb3qjn53hwdn791whfcg6k7mk3-test-relROExplicitEnabled.drv', '/nix/store/q3bd6xwdfgad005kyvgk3mnqxx1f69zw-test-fortify3StdenvUnsuppDoesntUnsuppFortify1.drv', '/nix/store/r21vwdc0izfmgm14a0wshfbzb03mgv5q-test-sfa3StdenvUnsuppDoesntUnsuppSfa1.drv', '/nix/store/rf4iwpzq3d7mzajipnigzdymiqb220vl-test-sfa3explicitDisabledDoesntDisableSfa1.drv', '/nix/store/vls4jfgz45cdwcc45afk7jqa5vxnyain-test-fortify1ExplicitDisabledCmdlineEnabled.drv', '/nix/store/w1sl16bifkjn3iyjq65k0w18xcrssq4l-test-sfa3StdenvUnsuppDoesntUnsuppSfa1.drv', '/nix/store/x7yjfn2fjbcav5qqr4vcagldn56s6whr-test-pieExplicitEnabled.drv', '/nix/store/y97gb3p50bac0m368df17mypavz066j2-test-sfa1explicitEnabled.drv', '/nix/store/zqqd2xzh5nbyzrj1fpq54rw2cc0iy4mr-test-sfa1explicitEnabled.drv' failed
</pre>

Any other way I should test this? This is on `x86_64-linux` on NixOS.
