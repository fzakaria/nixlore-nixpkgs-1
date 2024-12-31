From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xoscope
Date: Tue, 31 Dec 2024 16:47:59 +0000
Message-ID: <369624.c2566586463@nixpkgs.nixlore.dev>
In-Reply-To: <369624@nixpkgs.nixlore.dev>
References: <369624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369624#issuecomment-2566586463
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc13 -> 14 wrecks the configure script, makes it unable to run:
```c
if test "$ac_cv_lib_comedi_comedi_open" = "yes"; then :
  { $as_echo "$as_me:${as_lineno-$LINENO}: checking how many arguments comedi_get_cmd_generic_timed takes" >&5
$as_echo_n "checking how many arguments comedi_get_cmd_generic_timed takes... " >&6; }
	    cat confdefs.h - <<_ACEOF >conftest.$ac_ext
/* end confdefs.h.  */

#include <comedilib.h>
main() {
       comedi_get_cmd_generic_timed(NULL, NULL, NULL, 0, 0);
}
_ACEOF
if ac_fn_c_try_compile "$LINENO"; then :
  comedi_get_cmd_generic_timed=5args
else
  comedi_get_cmd_generic_timed=4args
fi
```
which results in `configurePhase` defaulting to "checking how many arguments comedi_get_cmd_generic_timed takes... 4"

(tested by throwing in gcc13 into the `nativeBuildInputs`)

so either:
1. tell new gcc to ignore the errors, or
2. fix the configure script
