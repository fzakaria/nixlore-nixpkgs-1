From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fwupd: 2.0.5 -> 2.0.6
Date: Fri, 14 Feb 2025 13:45:46 +0000
Message-ID: <382047.c2659379508@nixpkgs.nixlore.dev>
In-Reply-To: <382047@nixpkgs.nixlore.dev>
References: <382047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382047#issuecomment-2659379508
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The very last test fails:
```
[30/32] 🌕 uefi-dbx-self-test                                0s^M30/32 uefi-dbx-self-test                     OK              0.12s
[31/32] 🌖 fu-self-test                                      0s^M[31/32] 🌗 fu-self-test                                      0s^M[31/32] 🌘 fu-self-test                                      1s^M[31/32] 🌑 fu-self-test                                      2s^M[31/32] 🌒 fu-self-test                                      3s^M31/32 fu-self-test                           OK              3.29s
[32/32] 🌓 fu-self-test                                      0s^M32/32 fu-self-test                           FAIL            0.08s   killed by signal 6 SIGABRT
>>> MALLOC_PERTURB_=19 LD_LIBRARY_PATH=/build/source/build/libfwupd MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 G_DEBUG=fatal-criticals /build/source/build/src/fu-polkit-test
 ✀
stdout:
TAP version 14
# random seed: R02Sc493079fa0cf6f38a6774da05c398c67
1..1
# Start of fwupd tests
not ok /fwupd/polkit-agent - ERROR:../src/fu-polkit-test.c:19:fu_polkit_agent_func: assertion failed (error == NULL): missing pkttyagent (FwupdError, 10)
Bail out!
stderr:
**
ERROR:../src/fu-polkit-test.c:19:fu_polkit_agent_func: assertion failed (error == NULL): missing pkttyagent (FwupdError, 10)



Summary of Failures:

32/32 fu-self-test                   FAIL            0.08s   killed by signal 6 SIGABRT

Ok:                 31
Expected Fail:      0
Fail:               1
Unexpected Pass:    0
Skipped:            0
Timeout:            0
```
