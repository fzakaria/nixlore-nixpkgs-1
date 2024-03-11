From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.string2path: fixed build
Date: Mon, 11 Mar 2024 17:24:49 +0000
Message-ID: <294464.c1989019479@nixpkgs.nixlore.dev>
In-Reply-To: <294464@nixpkgs.nixlore.dev>
References: <294464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294464#issuecomment-1989019479
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what to do about this one. The R package builds and seems to work. However, the example panics in the plotting phase. Is this the problem of the rust code, or the R package?
```
thread '<unnamed>' panicked at /build/string2path/src/rust/vendor/lyon_tessellation/src/fill.rs:1545:44:
index out of bounds: the len is 1 but the index is 1
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::panicking::panic_bounds_check
   3: lyon_tessellation::fill::FillTessellator::process_events
   4: lyon_tessellation::fill::FillTessellator::tessellate_impl
   5: string2path::string2any_family
   6: string2fill_family
   7: string2fill_family__impl
             at /build/string2path/src/init.c:60:16
   8: R_doDotCall
   9: bcEval
  10: Rf_eval.localalias
  11: R_execClosure
  12: Rf_applyClosure
  13: bcEval
  14: Rf_eval.localalias
  15: forcePromise
  16: Rf_eval.localalias
  17: do_usemethod
  18: bcEval
  19: Rf_eval.localalias
  20: R_execClosure
  21: Rf_applyClosure
  22: bcEval
  23: Rf_eval.localalias
  24: R_execClosure
  25: Rf_applyClosure
  26: Rf_eval.localalias
  27: do_set
  28: Rf_eval.localalias
  29: do_begin
  30: Rf_eval.localalias
  31: Rf_eval.localalias
  32: do_eval
  33: bcEval
  34: Rf_eval.localalias
  35: R_execClosure
  36: Rf_applyClosure
  37: bcEval
  38: Rf_eval.localalias
  39: forcePromise
  40: Rf_eval.localalias
  41: do_withVisible
  42: do_internal
  43: bcEval
  44: Rf_eval.localalias
  45: R_execClosure
  46: Rf_applyClosure
  47: bcEval
  48: Rf_eval.localalias
  49: R_execClosure
  50: Rf_applyClosure
  51: bcEval
  52: Rf_eval.localalias
  53: R_execClosure
  54: Rf_applyClosure
  55: Rf_eval.localalias
  56: Rf_ReplIteration
  57: R_ReplConsole
  58: run_Rmainloop
  59: run_Rmainloop
  60: _cffi_f_run_Rmainloop
  61: cfunction_vectorcall_NOARGS
  62: PyObject_Vectorcall
  63: _PyEval_EvalFrameDefault.localalias
  64: _PyEval_Vector.constprop.0
  65: PyEval_EvalCode.localalias
  66: run_mod
  67: _PyRun_SimpleFileObject
  68: _PyRun_AnyFileObject
  69: Py_RunMain
  70: __libc_start_call_main
  71: __libc_start_main@GLIBC_2.2.5
  72: _start
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
fatal runtime error: failed to initiate panic, error 5
Aborted (core dumped)

```
