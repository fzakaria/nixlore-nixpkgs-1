From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freerdp3: winpr_assert causes Remmina to crash very often
Date: Sun, 09 Mar 2025 14:46:12 +0000
Message-ID: <384981.c2708894277@nixpkgs.nixlore.dev>
In-Reply-To: <384981@nixpkgs.nixlore.dev>
References: <384981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384981#issuecomment-2708894277
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this issue or a similar issue but I have not installed the Reminna service, I only have `freerdp` from 24.11 stable release.

I've tried both `xfreerdp` and `wlfreerdp` into a Windows 11 virtual machine running locally, this worked fine previously but I can't pinpoint the exact `nixpkgs` revision/commit for which it worked right now.

Here are my logs :
```bash
[15:46:40:077] [3164954:00304b1b] [INFO][com.freerdp.channels.rdpsnd.client] - [rdpsnd_load_device_plugin]: [static] Loaded fake backend for rdpsnd
[15:46:40:077] [3164954:00304b1b] [INFO][com.freerdp.channels.drdynvc.client] - [dvcman_load_addin]: Loading Dynamic Virtual Channel ainput
[15:46:40:077] [3164954:00304b1b] [INFO][com.freerdp.channels.drdynvc.client] - [dvcman_load_addin]: Loading Dynamic Virtual Channel rdpgfx
[15:46:40:077] [3164954:00304b1b] [INFO][com.freerdp.channels.drdynvc.client] - [dvcman_load_addin]: Loading Dynamic Virtual Channel rdpsnd
[15:46:40:194] [3164954:00304bc9] [INFO][com.freerdp.channels.rdpsnd.client] - [rdpsnd_load_device_plugin]: [dynamic] Loaded fake backend for rdpsnd
[15:46:40:480] [3164954:00304bc9] [FATAL][com.freerdp.winpr.assert] - [winpr_int_assert]: !overlapping(pDstData, nXDst, nYDst, nDstStep, FreeRDPGetBytesPerPixel(DstFormat), pSrcData, nXSrc, nYSrc, nSrcStep, FreeRDPGetBytesPerPixel(SrcFormat), nWidth, nHeight) [build/libfreerdp/codec/CMakeFiles/freerdp-codecs.dir/compiler_depend.ts:freerdp_image_copy_no_overlap:1614]
[15:46:40:480] [3164954:00304bc9] [FATAL][com.freerdp.winpr.assert] - [winpr_log_backtrace_ex]: 0: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libwinpr3.so.3 [0x7fb621eac000], dli_sname=winpr_backtrace [0x7fb621f25ed0]
[15:46:40:480] [3164954:00304bc9] [FATAL][com.freerdp.winpr.assert] - [winpr_log_backtrace_ex]: 1: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libwinpr3.so.3 [0x7fb621eac000], dli_sname=winpr_log_backtrace_ex [0x7fb621f26300]
[15:46:40:480] [3164954:00304bc9] [FATAL][com.freerdp.winpr.assert] - [winpr_log_backtrace_ex]: 2: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libfreerdp3.so.3 [0x7fb622000000], dli_sname=(null) [(nil)]
[15:46:40:480] [3164954:00304bc9] [FATAL][com.freerdp.winpr.assert] - [winpr_log_backtrace_ex]: 3: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libfreerdp3.so.3 [0x7fb622000000], dli_sname=freerdp_image_copy_no_overlap [0x7fb622174f60]
[15:46:40:480] [3164954:00304bc9] [FATAL][com.freerdp.winpr.assert] - [winpr_log_backtrace_ex]: 4: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libfreerdp3.so.3 [0x7fb622000000], dli_sname=(null) [(nil)]
[15:46:40:480] [3164954:00304bc9] [FATAL][com.freerdp.winpr.assert] - [winpr_log_backtrace_ex]: 5: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libfreerdp-client3.so.3 [0x7fb622408000], dli_sname=(null) [(nil)]
[15:46:40:480] [3164954:00304bc9] [FATAL][com.freerdp.winpr.assert] - [winpr_log_backtrace_ex]: 6: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libfreerdp-client3.so.3 [0x7fb622408000], dli_sname=(null) [(nil)]
[15:46:40:480] [3164954:00304bc9] [FATAL][com.freerdp.winpr.assert] - [winpr_log_backtrace_ex]: 7: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libfreerdp-client3.so.3 [0x7fb622408000], dli_sname=(null) [(nil)]
[15:46:40:480] [3164954:00304bc9] [FATAL][com.freerdp.winpr.assert] - [winpr_log_backtrace_ex]: 8: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libfreerdp-client3.so.3 [0x7fb622408000], dli_sname=(null) [(nil)]
[15:46:40:480] [3164954:00304bc9] [FATAL][com.freerdp.winpr.assert] - [winpr_log_backtrace_ex]: 9: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libwinpr3.so.3 [0x7fb621eac000], dli_sname=(null) [(nil)]
[15:46:40:480] [3164954:00304bc9] [FATAL][com.freerdp.winpr.assert] - [winpr_log_backtrace_ex]: 10: dli_fname=/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6 [0x7fb621a81000], dli_sname=(null) [(nil)]
[15:46:40:480] [3164954:00304bc9] [FATAL][com.freerdp.winpr.assert] - [winpr_log_backtrace_ex]: 11: dli_fname=/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6 [0x7fb621a81000], dli_sname=(null) [(nil)]
[15:46:40:480] [3164954:00304bc9] [FATAL][com.freerdp.winpr.assert] - [winpr_log_backtrace_ex]: 12: unresolvable, address=(nil)
[15:46:40:480] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [fatal_handler]: Caught signal 'Aborted' [6]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 0: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libwinpr3.so.3 [0x7fb621eac000], dli_sname=winpr_backtrace [0x7fb621f25ed0]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 1: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libwinpr3.so.3 [0x7fb621eac000], dli_sname=winpr_log_backtrace_ex [0x7fb621f26300]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 2: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libfreerdp3.so.3 [0x7fb622000000], dli_sname=(null) [(nil)]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 3: dli_fname=/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6 [0x7fb621a81000], dli_sname=(null) [(nil)]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 4: dli_fname=/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6 [0x7fb621a81000], dli_sname=(null) [(nil)]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 5: dli_fname=/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6 [0x7fb621a81000], dli_sname=gsignal [0x7fb621ac1560]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 6: dli_fname=/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6 [0x7fb621a81000], dli_sname=abort [0x7fb621aa985e]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 7: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libfreerdp3.so.3 [0x7fb622000000], dli_sname=(null) [(nil)]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 8: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libfreerdp3.so.3 [0x7fb622000000], dli_sname=freerdp_image_copy_no_overlap [0x7fb622174f60]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 9: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libfreerdp3.so.3 [0x7fb622000000], dli_sname=(null) [(nil)]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 10: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libfreerdp-client3.so.3 [0x7fb622408000], dli_sname=(null) [(nil)]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 11: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libfreerdp-client3.so.3 [0x7fb622408000], dli_sname=(null) [(nil)]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 12: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libfreerdp-client3.so.3 [0x7fb622408000], dli_sname=(null) [(nil)]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 13: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libfreerdp-client3.so.3 [0x7fb622408000], dli_sname=(null) [(nil)]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 14: dli_fname=/nix/store/jmmrdf6a6r5rzlw8z8dca1da17kl3l2n-freerdp-3.9.0/bin/../lib/libwinpr3.so.3 [0x7fb621eac000], dli_sname=(null) [(nil)]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 15: dli_fname=/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6 [0x7fb621a81000], dli_sname=(null) [(nil)]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 16: dli_fname=/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6 [0x7fb621a81000], dli_sname=(null) [(nil)]
[15:46:40:481] [3164954:00304bc9] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 17: unresolvable, address=(nil)
[1]    3164954 IOT instruction (core dumped)  xfreerdp /u:'REDACTED' /v:127.0.0.1
```

Actually my issue is fixed in unstable (fixed in freerdp 3.10 and above), sorry for the noise, it was related to this https://github.com/FreeRDP/FreeRDP/issues/11118
