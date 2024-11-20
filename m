From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singular: 4.3.2p16 -> 4.4.0p6
Date: Wed, 20 Nov 2024 15:30:09 +0000
Message-ID: <357545.c2488896224@nixpkgs.nixlore.dev>
In-Reply-To: <357545@nixpkgs.nixlore.dev>
References: <357545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357545#issuecomment-2488896224
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `rings/morphisms.pyx` timeout seems real. This is the stack trace when the test runner interrupts the test:
```
sage: all(p.is_homogeneous() for p in phi.im_gens())                        # needs sage.libs.singular ## line 1419 ##
True
sage: phi.inverse().im_gens()[:5]                                           # needs sage.libs.singular ## line 1421 ##
------------------------------------------------------------------------
/nix/store/mqrgmwgq120vvin9wqjacksszabgm5is-python3-3.12.7-env/lib/python3.12/site-packages/cysignals/signals.cpython-312-x86_64-linux-gnu.so(+0x971b) [0x7f535484d71b]
/nix/store/mqrgmwgq120vvin9wqjacksszabgm5is-python3-3.12.7-env/lib/python3.12/site-packages/cysignals/signals.cpython-312-x86_64-linux-gnu.so(+0x97e6) [0x7f535484d7e6]
/nix/store/mqrgmwgq120vvin9wqjacksszabgm5is-python3-3.12.7-env/lib/python3.12/site-packages/cysignals/signals.cpython-312-x86_64-linux-gnu.so(+0xc07b) [0x7f535485007b]
/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36/lib/libc.so.6(+0x40620) [0x7f5355847620]
/nix/store/a8k71j15dkbfy7r1rc7dnlavf3r2wcak-singular-4.4.0p7/bin/../lib/singular/MOD/p_Procs_FieldZp.so(p_Add_q__FieldZp_LengthSeven_OrdNomog+0x68) [0x7f52d5c67bb8]
/nix/store/a8k71j15dkbfy7r1rc7dnlavf3r2wcak-singular-4.4.0p7/lib/libpolys-4.4.0.so(_Z19kBucketCanonicalizeP7kBucket+0x68) [0x7f52f3cbed48]
/nix/store/a8k71j15dkbfy7r1rc7dnlavf3r2wcak-singular-4.4.0p7/lib/libSingular-4.4.0.so(_Z8redHomogP8sLObjectP10skStrategy+0x1dc) [0x7f52f40a925c]
/nix/store/a8k71j15dkbfy7r1rc7dnlavf3r2wcak-singular-4.4.0p7/lib/libSingular-4.4.0.so(_Z3bbaP10sip_sidealS0_P6intvecP9bigintmatP10skStrategy+0x360) [0x7f52f40b0fa0]
/nix/store/a8k71j15dkbfy7r1rc7dnlavf3r2wcak-singular-4.4.0p7/lib/libSingular-4.4.0.so(_Z13kStd_internalP10sip_sidealS0_6tHomogPP6intvecP9bigintmatiiS3_PFiP10skStrategyE+0x442) [0x7f52f409a262]
/nix/store/a8k71j15dkbfy7r1rc7dnlavf3r2wcak-singular-4.4.0p7/lib/libSingular-4.4.0.so(_Z11kTryHilbstdP10sip_sidealS0_+0x368) [0x7f52f40c1c28]
/nix/store/a8k71j15dkbfy7r1rc7dnlavf3r2wcak-singular-4.4.0p7/lib/libSingular-4.4.0.so(_Z4kStdP10sip_sidealS0_6tHomogPP6intvecP9bigintmatiiS3_PFiP10skStrategyE+0x13a) [0x7f52f409abea]
/nix/store/a8k71j15dkbfy7r1rc7dnlavf3r2wcak-singular-4.4.0p7/lib/libSingular-4.4.0.so(+0x39b31b) [0x7f52f419b31b]
/nix/store/a8k71j15dkbfy7r1rc7dnlavf3r2wcak-singular-4.4.0p7/lib/libSingular-4.4.0.so(_Z13idEliminationP10sip_sidealP8spolyrecP9bigintmat9GbVariant+0x7ed) [0x7f52f41a22cd]
/nix/store/a8k71j15dkbfy7r1rc7dnlavf3r2wcak-singular-4.4.0p7/lib/libSingular-4.4.0.so(+0x8f2e5) [0x7f52f3e8f2e5]
/nix/store/a8k71j15dkbfy7r1rc7dnlavf3r2wcak-singular-4.4.0p7/lib/libSingular-4.4.0.so(+0xb4373) [0x7f52f3eb4373]
/nix/store/a8k71j15dkbfy7r1rc7dnlavf3r2wcak-singular-4.4.0p7/lib/libSingular-4.4.0.so(_Z12iiExprArith2P6sleftvS0_iS0_i+0x139) [0x7f52f3eb4a09]
/nix/store/mqrgmwgq120vvin9wqjacksszabgm5is-python3-3.12.7-env/lib/python3.12/site-packages/sage/libs/singular/function.cpython-312-x86_64-linux-gnu.so(+0x157a1) [0x7f52f394b7a1]
/nix/store/mqrgmwgq120vvin9wqjacksszabgm5is-python3-3.12.7-env/lib/python3.12/site-packages/sage/libs/singular/function.cpython-312-x86_64-linux-gnu.so(+0x31eef) [0x7f52f3967eef]
/nix/store/mqrgmwgq120vvin9wqjacksszabgm5is-python3-3.12.7-env/lib/python3.12/site-packages/sage/libs/singular/function.cpython-312-x86_64-linux-gnu.so(+0x32812) [0x7f52f3968812]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(_PyObject_MakeTpCall+0x81) [0x7f5355c0c331]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0x69b5) [0x7f5355b0bbd5]
/nix/store/mqrgmwgq120vvin9wqjacksszabgm5is-python3-3.12.7-env/lib/python3.12/site-packages/sage/rings/morphism.cpython-312-x86_64-linux-gnu.so(+0x4cc0b) [0x7f52f6ff7c0b]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(+0x1944a7) [0x7f5355b944a7]
/nix/store/mqrgmwgq120vvin9wqjacksszabgm5is-python3-3.12.7-env/lib/python3.12/site-packages/sage/rings/morphism.cpython-312-x86_64-linux-gnu.so(+0x46520) [0x7f52f6ff1520]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(+0x294366) [0x7f5355c94366]
/nix/store/mqrgmwgq120vvin9wqjacksszabgm5is-python3-3.12.7-env/lib/python3.12/site-packages/sage/misc/cachefunc.cpython-312-x86_64-linux-gnu.so(+0x1c9d6) [0x7f53549999d6]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(_PyObject_MakeTpCall+0x81) [0x7f5355c0c331]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0x69b5) [0x7f5355b0bbd5]
/nix/store/mqrgmwgq120vvin9wqjacksszabgm5is-python3-3.12.7-env/lib/python3.12/site-packages/sage/misc/cachefunc.cpython-312-x86_64-linux-gnu.so(+0x1c9d6) [0x7f53549999d6]
/nix/store/mqrgmwgq120vvin9wqjacksszabgm5is-python3-3.12.7-env/lib/python3.12/site-packages/sage/rings/morphism.cpython-312-x86_64-linux-gnu.so(+0x17b4a) [0x7f52f6fc2b4a]
/nix/store/mqrgmwgq120vvin9wqjacksszabgm5is-python3-3.12.7-env/lib/python3.12/site-packages/sage/rings/morphism.cpython-312-x86_64-linux-gnu.so(+0x2c35a) [0x7f52f6fd735a]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(+0x294366) [0x7f5355c94366]
/nix/store/mqrgmwgq120vvin9wqjacksszabgm5is-python3-3.12.7-env/lib/python3.12/site-packages/sage/misc/cachefunc.cpython-312-x86_64-linux-gnu.so(+0x1c9d6) [0x7f53549999d6]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(_PyObject_MakeTpCall+0x81) [0x7f5355c0c331]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0x69b5) [0x7f5355b0bbd5]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(PyEval_EvalCode+0x15d) [0x7f5355d2583d]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(+0x39f71d) [0x7f5355d9f71d]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0x77c7) [0x7f5355b0c9e7]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(_PyObject_FastCallDictTstate+0x101) [0x7f5355c0c5e1]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(+0x20cac7) [0x7f5355c0cac7]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(_PyObject_MakeTpCall+0x81) [0x7f5355c0c331]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0x69b5) [0x7f5355b0bbd5]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(_PyObject_FastCallDictTstate+0x62) [0x7f5355c0c542]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(+0x20cd85) [0x7f5355c0cd85]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(+0x18a847) [0x7f5355b8a847]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(_PyObject_MakeTpCall+0x81) [0x7f5355c0c331]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0x69b5) [0x7f5355b0bbd5]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(PyEval_EvalCode+0x15d) [0x7f5355d2583d]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(+0x329e10) [0x7f5355d29e10]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(+0x38f41d) [0x7f5355d8f41d]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(_PyRun_SimpleFileObject+0x245) [0x7f5355dff455]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(_PyRun_AnyFileObject+0xf1) [0x7f5355e001b1]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/libpython3.12.so.1.0(Py_RunMain+0xd6a) [0x7f5355e06a5a]
/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36/lib/libc.so.6(+0x2a27e) [0x7f535583127e]
/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36/lib/libc.so.6(__libc_start_main+0x89) [0x7f5355831339]
/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/bin/python3(_start+0x25) [0x401075]
```
I will try to update to `4.4.0p6` instead.
