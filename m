From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Mon, 15 Jul 2024 07:29:44 +0000
Message-ID: <326272.c2227859607@nixpkgs.nixlore.dev>
In-Reply-To: <326272@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#issuecomment-2227859607
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pitkling Thanks for working on this! I tried the changes on your branch, but I'm getting a test failure locally:
```
error: builder for '/nix/store/9gjlwh13fr53x9nsr0zmgg13ifdwxki7-fprintd-tod-1.90.9.drv' failed with exit code 12;
       last 10 log lines:
       > 153/160 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_verify_script                                                     FAIL            0.44s   exit status 1
       >
       > Ok:                 148
       > Expected Fail:      0
       > Fail:               12
       > Unexpected Pass:    0
       > Skipped:            0
       > Timeout:            0
       >
       > Full log written to /build/source/build/meson-logs/testlog.txt
       For full logs, run 'nix log /nix/store/9gjlwh13fr53x9nsr0zmgg13ifdwxki7-fprintd-tod-1.90.9.drv'.
error: 1 dependencies of derivation '/nix/store/byqsadln65n4v8h38k5sj2mvw1f96kfa-chfn.pam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i0lg3lhlyn80zh1w0agi636m3zmp11nd-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5gnwb40h0fyy2sbwjjlbjn9lpk8sf59h-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0figcyj70qsbli9j656r3b566x1khyja-nixos-system-xxx-24.11.20240712.7e7c39e.drv' failed to build
```

Partial output of `nix log`:
```
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/test_fprintd_utils.py", line 203, in setUp
    self.setup_device()
  File "/build/source/tests/test_fprintd_utils.py", line 90, in setup_device
    self.device_path = self.obj_fprintd_mock.AddDevice(
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/01mps72j158sz693xl6sjcixaz6wbld7-python3.12-dbus-python-1.3.2/lib/python3.12/site-packages/dbus/proxies.py", line 141, in __call__
    return self._connection.call_blocking(self._named_service,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/01mps72j158sz693xl6sjcixaz6wbld7-python3.12-dbus-python-1.3.2/lib/python3.12/site-packages/dbus/connection.py", line 634, in call_blocking
    reply_message = self.send_message_with_reply_and_block(
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dbus.exceptions.DBusException: org.freedesktop.DBus.Error.InvalidArgs: Invalid arguments: More items found in D-Bus signature than in Python arguments

----------------------------------------------------------------------
Ran 1 test in 0.288s

FAILED (errors=1)


[154-160/160] 🌔 fprintd:dist / check-translations                                                                                                                                          0/30s^M154/160 fprintd:>
[155-160/160] 🌕 fprintd:dist / check-translations                                                                                                                                          0/30s^M155/160 fprintd:>
[156-160/160] 🌖 fprintd:dist / check-translations                                                                                                                                          0/30s^M156/160 fprintd:>
[157-160/160] 🌗 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_multiple_verify                                                  2/30s^M157/160 fprintd:>
[158-160/160] 🌘 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_verify_done_disconnect                                                                     2/30s^M158/160 fprintd:>
[159-160/160] 🌑 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_verify_done_disconnect                                                                     2/30s^M[159-160/160] 🌒>
[160/160] 🌓 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_verify_done_disconnect                                                                         2/30s^M[160/160] 🌔 fpr>

Summary of Failures:

133/160 fprintd:+test_fprintd_utils+TestFprintdUtils / TestFprintdUtils.test_fprintd_delete                                                                        FAIL            0.47s   exit status 1
135/160 fprintd:+test_fprintd_utils+TestFprintdUtils / TestFprintdUtils.test_fprintd_list                                                                          FAIL            0.45s   exit status 1
136/160 fprintd:+test_fprintd_utils+TestFprintdUtils / TestFprintdUtils.test_fprintd_enroll                                                                        FAIL            0.51s   exit status 1
137/160 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_list_all_fingers                                                  FAIL            0.42s   exit status 1
143/160 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_multiple_verify_fails                                             FAIL            0.48s   exit status 1
144/160 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_verify_any_finger_no_identification                               FAIL            0.41s   exit status 1
146/160 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_verify_any_finger_identification                                  FAIL            0.47s   exit status 1
147/160 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_verify                                                            FAIL            0.56s   exit status 1
148/160 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_verify_not_enrolled_fingers                                       FAIL            0.40s   exit status 1
150/160 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_verify_no_enrolled_fingers                                        FAIL            0.51s   exit status 1
151/160 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_verify_enrolled_fingers                                           FAIL            0.53s   exit status 1
153/160 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_verify_script                                                     FAIL            0.44s   exit status 1

Ok:                 148
Expected Fail:      0
Fail:               12
Unexpected Pass:    0
Skipped:            0
Timeout:            0

Full log written to /build/source/build/meson-logs/testlog.txt
```

Any idea why this is happening?
