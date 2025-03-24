From: "reversebeginner" <reversebeginner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/binfmt: cannot build NixOS with boot.binfmt.preferStaticEmulators on aarch64
Date: Mon, 24 Mar 2025 10:15:43 +0000
Message-ID: <392673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392673
X-GitHub-Login: reversebeginner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I'd like to build docker for `linux/amd64` inside my `linux/aarch64` machine, no success until I found [this thread](https://discourse.nixos.org/t/docker-ignoring-platform-when-run-in-nixos/21120/21) which says I need to add this:

```nix
boot.binfmt = {
  emulatedSystems = [ "x86_64-linux" ];
  preferStaticEmulators = true; # Make it work with Docker
};
```

However, error on nixos-rebuild, see logs attachment.

### Steps to reproduce

Just rebuild NixOS with the following configuration on aarch64

```nix
boot.binfmt = {
  emulatedSystems = [ "x86_64-linux" ];
  preferStaticEmulators = true; # Make it work with Docker
};
```

### Expected behaviour

Successfully rebuild NixOS

### Screenshots

_No response_

### Relevant log output

```console
building the system configuration...
error: builder for '/nix/store/zlwh324krma9ni12g0sm4987mzsi8jyk-qemu-user-static-aarch64-unknown-linux-musl-9.2.2.drv' failed with exit code 1;
       last 25 log lines:
       > [2655/2740] Linking target subprojects/libvhost-user/link-test
       > [2656/2740] Compiling C object tests/unit/test-keyval.p/test-keyval.c.o
       > [2657/2740] Generating trace/trace-events-all with a custom command (wrapped by meson to capture output)
       > [2658/2740] Compiling C object tests/unit/test-qemu-opts.p/test-qemu-opts.c.o
       > [2659/2740] Linking target qemu-alpha
       > [2660/2740] Linking target qemu-arm
       > [2661/2740] Linking target qemu-aarch64
       > FAILED: qemu-aarch64
       > aarch64-unknown-linux-musl-gcc  -o qemu-aarch64 libcommon.a.p/gdbstub_syscalls.c.o libcommon.a.p/hw_core_cpu-common.c.o libcommon.a.p/hw_core_machine-smp.c.o libcommon.a.p/cpu-common.c.o libcommon.a.p/page-vary-common.c.o libcommon.a.p/disas_disas-host.c.o libcommon.a.p/disas_disas-target.c.o libcommon.a.p/disas_objdump.c.o libcommon.a.p/disas_disas-common.c.o libcommon.a.p/semihosting_stubs-all.c.o libcommon.a.p/accel_tcg_cpu-exec-common.c.o libcommon.a.p/accel_accel-user.c.o libcommon.a.p/common-user_safe-syscall.S.o libcommon.a.p/common-user_safe-syscall-error.c.o libqemu-aarch64-linux-user.a.p/linux-user_aarch64_signal.c.o libqemu-aarch64-linux-user.a.p/linux-user_aarch64_cpu_loop.c.o libqemu-aarch64-linux-user.a.p/target_arm_cpu.c.o libqemu-aarch64-linux-user.a.p/target_arm_debug_helper.c.o libqemu-aarch64-linux-user.a.p/target_arm_gdbstub.c.o libqemu-aarch64-linux-user.a.p/target_arm_helper.c.o libqemu-aarch64-linux-user.a.p/target_arm_vfp_helper.c.o libqemu-aarch64-linux-user.a.p/target_arm_kvm-stub.c.o libqemu-aarch64-linux-user.a.p/target_arm_cpu64.c.o libqemu-aarch64-linux-user.a.p/target_arm_gdbstub64.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_cpu32.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_gengvec.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_translate.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_translate-m-nocp.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_translate-mve.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_translate-neon.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_translate-vfp.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_crypto_helper.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_hflags.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_iwmmxt_helper.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_m_helper.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_mve_helper.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_neon_helper.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_op_helper.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_tlb_helper.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_vec_helper.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_cpu64.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_gengvec64.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_translate-a64.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_translate-sve.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_translate-sme.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_helper-a64.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_mte_helper.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_pauth_helper.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_sme_helper.c.o libqemu-aarch64-linux-user.a.p/target_arm_tcg_sve_helper.c.o libqemu-aarch64-linux-user.a.p/trace_control-target.c.o libqemu-aarch64-linux-user.a.p/gdbstub_user-target.c.o libqemu-aarch64-linux-user.a.p/cpu-target.c.o libqemu-aarch64-linux-user.a.p/page-target.c.o libqemu-aarch64-linux-user.a.p/page-vary-target.c.o libqemu-aarch64-linux-user.a.p/semihosting_guestfd.c.o libqemu-aarch64-linux-user.a.p/semihosting_syscalls.c.o libqemu-aarch64-linux-user.a.p/semihosting_arm-compat-semi.c.o libqemu-aarch64-linux-user.a.p/fpu_softfloat.c.o libqemu-aarch64-linux-user.a.p/accel_accel-target.c.o libqemu-aarch64-linux-user.a.p/accel_tcg_tcg-all.c.o libqemu-aarch64-linux-user.a.p/accel_tcg_cpu-exec.c.o libqemu-aarch64-linux-user.a.p/accel_tcg_tb-maint.c.o libqemu-aarch64-linux-user.a.p/accel_tcg_tcg-runtime-gvec.c.o libqemu-aarch64-linux-user.a.p/accel_tcg_tcg-runtime.c.o libqemu-aarch64-linux-user.a.p/accel_tcg_translate-all.c.o libqemu-aarch64-linux-user.a.p/accel_tcg_translator.c.o libqemu-aarch64-linux-user.a.p/accel_tcg_user-exec.c.o libqemu-aarch64-linux-user.a.p/accel_tcg_user-exec-stub.c.o libqemu-aarch64-linux-user.a.p/linux-user_elfload.c.o libqemu-aarch64-linux-user.a.p/linux-user_exit.c.o libqemu-aarch64-linux-user.a.p/linux-user_fd-trans.c.o libqemu-aarch64-linux-user.a.p/linux-user_linuxload.c.o libqemu-aarch64-linux-user.a.p/linux-user_main.c.o libqemu-aarch64-linux-user.a.p/linux-user_mmap.c.o libqemu-aarch64-linux-user.a.p/linux-user_signal.c.o libqemu-aarch64-linux-user.a.p/linux-user_strace.c.o libqemu-aarch64-linux-user.a.p/linux-user_syscall.c.o libqemu-aarch64-linux-user.a.p/linux-user_thunk.c.o libqemu-aarch64-linux-user.a.p/linux-user_uaccess.c.o libqemu-aarch64-linux-user.a.p/linux-user_uname.c.o libqemu-aarch64-linux-user.a.p/linux-user_flatload.c.o libqemu-aarch64-linux-user.a.p/linux-user_semihost.c.o libqemu-aarch64-linux-user.a.p/linux-user_aarch64_mte_user_helper.c.o libqemu-aarch64-linux-user.a.p/meson-generated_.._aarch64-linux-user-gdbstub-xml.c.o libhwcore.a.p/hw_core_bus.c.o libhwcore.a.p/hw_core_qdev-properties.c.o libhwcore.a.p/hw_core_qdev.c.o libhwcore.a.p/hw_core_resetcontainer.c.o libhwcore.a.p/hw_core_resettable.c.o libhwcore.a.p/hw_core_vmstate-if.c.o libhwcore.a.p/hw_core_irq.c.o libhwcore.a.p/hw_core_clock.c.o libhwcore.a.p/hw_core_qdev-clock.c.o libqom.a.p/qom_container.c.o libqom.a.p/qom_object.c.o libqom.a.p/qom_object_interfaces.c.o libqom.a.p/qom_qom-qobject.c.o libevent-loop-base.a.p/event-loop-base.c.o gdbstub/libgdb_user.a.p/gdbstub.c.o gdbstub/libgdb_user.a.p/user.c.o tcg/libtcg_user.a.p/optimize.c.o tcg/libtcg_user.a.p/region.c.o tcg/libtcg_user.a.p/tcg.c.o tcg/libtcg_user.a.p/tcg-common.c.o tcg/libtcg_user.a.p/tcg-op.c.o tcg/libtcg_user.a.p/tcg-op-ldst.c.o tcg/libtcg_user.a.p/tcg-op-gvec.c.o tcg/libtcg_user.a.p/tcg-op-vec.c.o tcg/libtcg_user.a.p/perf.c.o -Wl,--as-needed -Wl,--no-undefined -pie -static-pie -fstack-protector-strong -Wl,-z,relro -Wl,-z,now -Wl,--start-group libqemuutil.a /nix/store/8rcw3badq1k9f49cdzv8wxa9628x5xfp-zlib-static-aarch64-unknown-linux-musl-1.3.1/lib/libz.a -lrt /nix/store/xi10iyqfb130rpv44mzbxf7dr0y7rayf-gnutls-static-aarch64-unknown-linux-musl-3.8.9/lib/libgnutls.a /nix/store/w0yadj70w7p26b55w1wksvjakggcp140-gmp-with-cxx-static-aarch64-unknown-linux-musl-6.3.0/lib/libgmp.a /nix/store/ifrhmrcqpb1qphxx10waz7ds4i144bzi-aarch64-unknown-linux-musl-gcc-14-20241116-lib/aarch64-unknown-linux-musl/lib/libatomic.a /nix/store/xhir0jp756lf96zikn8vrnmhkccnz2za-nettle-static-aarch64-unknown-linux-musl-3.10.1/lib/libhogweed.a /nix/store/xhir0jp756lf96zikn8vrnmhkccnz2za-nettle-static-aarch64-unknown-linux-musl-3.10.1/lib/libnettle.a /nix/store/2k5k60416i54bjms9jsz0zkc8bj1wjrd-libtasn1-static-aarch64-unknown-linux-musl-4.20.0/lib/libtasn1.a /nix/store/bpisydjj49gh1q66333828wcl6cihkzj-libidn2-static-aarch64-unknown-linux-musl-2.3.7/lib/libidn2.a -L/nix/store/8rcw3badq1k9f49cdzv8wxa9628x5xfp-zlib-static-aarch64-unknown-linux-musl-1.3.1/lib -L/nix/store/xi10iyqfb130rpv44mzbxf7dr0y7rayf-gnutls-static-aarch64-unknown-linux-musl-3.8.9/lib -L/nix/store/w0yadj70w7p26b55w1wksvjakggcp140-gmp-with-cxx-static-aarch64-unknown-linux-musl-6.3.0/lib -L/nix/store/xhir0jp756lf96zikn8vrnmhkccnz2za-nettle-static-aarch64-unknown-linux-musl-3.10.1/lib -L/nix/store/2k5k60416i54bjms9jsz0zkc8bj1wjrd-libtasn1-static-aarch64-unknown-linux-musl-4.20.0/lib -L/nix/store/bpisydjj49gh1q66333828wcl6cihkzj-libidn2-static-aarch64-unknown-linux-musl-2.3.7/lib -lunistring -lm -pthread /nix/store/716yg13k1fwx8yx0shvjq99arczm7hqf-glib-static-aarch64-unknown-linux-musl-2.82.4/lib/libglib-2.0.a /nix/store/g2zlc3v36vv24sh33q5s6rkbin8arazj-libsysprof-capture-static-aarch64-unknown-linux-musl-47.2/lib/libsysprof-capture-4.a /nix/store/vrcy71p3020j39lj8gkda8m315f2vkwj-pcre2-static-aarch64-unknown-linux-musl-10.44/lib/libpcre2-8.a -Wl,--end-group
       > /nix/store/xhir0jp756lf96zikn8vrnmhkccnz2za-nettle-static-aarch64-unknown-linux-musl-3.10.1/lib/libhogweed.a(ecc-secp224r1.o): in function `nettle_get_secp_224r1':
       > (.text+0x484): relocation truncated to fit: R_AARCH64_LD64_GOTPAGE_LO15 against symbol `_nettle_secp_224r1' defined in .data.rel.ro section in /nix/store/xhir0jp756lf96zikn8vrnmhkccnz2za-nettle-static-aarch64-unknown-linux-musl-3.10.1/lib/libhogweed.a(ecc-secp224r1.o)
       > /nix/store/688fm2vvrsw00aq47jg0l7f1ldnc6d4s-aarch64-unknown-linux-musl-binutils-2.43.1/bin/aarch64-unknown-linux-musl-ld: (.text+0x484): warning: too many GOT entries for -fpic, please recompile with -fPIC
       > /nix/store/688fm2vvrsw00aq47jg0l7f1ldnc6d4s-aarch64-unknown-linux-musl-binutils-2.43.1/bin/aarch64-unknown-linux-musl-ld: final link failed
       > collect2: error: ld returned 1 exit status
       > [2662/2740] Linking target qemu-aarch64_be
       > FAILED: qemu-aarch64_be
       > aarch64-unknown-linux-musl-gcc  -o qemu-aarch64_be libcommon.a.p/gdbstub_syscalls.c.o libcommon.a.p/hw_core_cpu-common.c.o libcommon.a.p/hw_core_machine-smp.c.o libcommon.a.p/cpu-common.c.o libcommon.a.p/page-vary-common.c.o libcommon.a.p/disas_disas-host.c.o libcommon.a.p/disas_disas-target.c.o libcommon.a.p/disas_objdump.c.o libcommon.a.p/disas_disas-common.c.o libcommon.a.p/semihosting_stubs-all.c.o libcommon.a.p/accel_tcg_cpu-exec-common.c.o libcommon.a.p/accel_accel-user.c.o libcommon.a.p/common-user_safe-syscall.S.o libcommon.a.p/common-user_safe-syscall-error.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_aarch64_signal.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_aarch64_cpu_loop.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_cpu.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_debug_helper.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_gdbstub.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_helper.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_vfp_helper.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_kvm-stub.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_cpu64.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_gdbstub64.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_cpu32.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_gengvec.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_translate.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_translate-m-nocp.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_translate-mve.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_translate-neon.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_translate-vfp.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_crypto_helper.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_hflags.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_iwmmxt_helper.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_m_helper.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_mve_helper.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_neon_helper.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_op_helper.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_tlb_helper.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_vec_helper.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_cpu64.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_gengvec64.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_translate-a64.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_translate-sve.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_translate-sme.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_helper-a64.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_mte_helper.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_pauth_helper.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_sme_helper.c.o libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_sve_helper.c.o libqemu-aarch64_be-linux-user.a.p/trace_control-target.c.o libqemu-aarch64_be-linux-user.a.p/gdbstub_user-target.c.o libqemu-aarch64_be-linux-user.a.p/cpu-target.c.o libqemu-aarch64_be-linux-user.a.p/page-target.c.o libqemu-aarch64_be-linux-user.a.p/page-vary-target.c.o libqemu-aarch64_be-linux-user.a.p/semihosting_guestfd.c.o libqemu-aarch64_be-linux-user.a.p/semihosting_syscalls.c.o libqemu-aarch64_be-linux-user.a.p/semihosting_arm-compat-semi.c.o libqemu-aarch64_be-linux-user.a.p/fpu_softfloat.c.o libqemu-aarch64_be-linux-user.a.p/accel_accel-target.c.o libqemu-aarch64_be-linux-user.a.p/accel_tcg_tcg-all.c.o libqemu-aarch64_be-linux-user.a.p/accel_tcg_cpu-exec.c.o libqemu-aarch64_be-linux-user.a.p/accel_tcg_tb-maint.c.o libqemu-aarch64_be-linux-user.a.p/accel_tcg_tcg-runtime-gvec.c.o libqemu-aarch64_be-linux-user.a.p/accel_tcg_tcg-runtime.c.o libqemu-aarch64_be-linux-user.a.p/accel_tcg_translate-all.c.o libqemu-aarch64_be-linux-user.a.p/accel_tcg_translator.c.o libqemu-aarch64_be-linux-user.a.p/accel_tcg_user-exec.c.o libqemu-aarch64_be-linux-user.a.p/accel_tcg_user-exec-stub.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_elfload.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_exit.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_fd-trans.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_linuxload.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_main.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_mmap.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_signal.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_strace.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_syscall.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_thunk.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_uaccess.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_uname.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_flatload.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_semihost.c.o libqemu-aarch64_be-linux-user.a.p/linux-user_aarch64_mte_user_helper.c.o libqemu-aarch64_be-linux-user.a.p/meson-generated_.._aarch64_be-linux-user-gdbstub-xml.c.o libhwcore.a.p/hw_core_bus.c.o libhwcore.a.p/hw_core_qdev-properties.c.o libhwcore.a.p/hw_core_qdev.c.o libhwcore.a.p/hw_core_resetcontainer.c.o libhwcore.a.p/hw_core_resettable.c.o libhwcore.a.p/hw_core_vmstate-if.c.o libhwcore.a.p/hw_core_irq.c.o libhwcore.a.p/hw_core_clock.c.o libhwcore.a.p/hw_core_qdev-clock.c.o libqom.a.p/qom_container.c.o libqom.a.p/qom_object.c.o libqom.a.p/qom_object_interfaces.c.o libqom.a.p/qom_qom-qobject.c.o libevent-loop-base.a.p/event-loop-base.c.o gdbstub/libgdb_user.a.p/gdbstub.c.o gdbstub/libgdb_user.a.p/user.c.o tcg/libtcg_user.a.p/optimize.c.o tcg/libtcg_user.a.p/region.c.o tcg/libtcg_user.a.p/tcg.c.o tcg/libtcg_user.a.p/tcg-common.c.o tcg/libtcg_user.a.p/tcg-op.c.o tcg/libtcg_user.a.p/tcg-op-ldst.c.o tcg/libtcg_user.a.p/tcg-op-gvec.c.o tcg/libtcg_user.a.p/tcg-op-vec.c.o tcg/libtcg_user.a.p/perf.c.o -Wl,--as-needed -Wl,--no-undefined -pie -static-pie -fstack-protector-strong -Wl,-z,relro -Wl,-z,now -Wl,--start-group libqemuutil.a /nix/store/8rcw3badq1k9f49cdzv8wxa9628x5xfp-zlib-static-aarch64-unknown-linux-musl-1.3.1/lib/libz.a -lrt /nix/store/xi10iyqfb130rpv44mzbxf7dr0y7rayf-gnutls-static-aarch64-unknown-linux-musl-3.8.9/lib/libgnutls.a /nix/store/w0yadj70w7p26b55w1wksvjakggcp140-gmp-with-cxx-static-aarch64-unknown-linux-musl-6.3.0/lib/libgmp.a /nix/store/ifrhmrcqpb1qphxx10waz7ds4i144bzi-aarch64-unknown-linux-musl-gcc-14-20241116-lib/aarch64-unknown-linux-musl/lib/libatomic.a /nix/store/xhir0jp756lf96zikn8vrnmhkccnz2za-nettle-static-aarch64-unknown-linux-musl-3.10.1/lib/libhogweed.a /nix/store/xhir0jp756lf96zikn8vrnmhkccnz2za-nettle-static-aarch64-unknown-linux-musl-3.10.1/lib/libnettle.a /nix/store/2k5k60416i54bjms9jsz0zkc8bj1wjrd-libtasn1-static-aarch64-unknown-linux-musl-4.20.0/lib/libtasn1.a /nix/store/bpisydjj49gh1q66333828wcl6cihkzj-libidn2-static-aarch64-unknown-linux-musl-2.3.7/lib/libidn2.a -L/nix/store/8rcw3badq1k9f49cdzv8wxa9628x5xfp-zlib-static-aarch64-unknown-linux-musl-1.3.1/lib -L/nix/store/xi10iyqfb130rpv44mzbxf7dr0y7rayf-gnutls-static-aarch64-unknown-linux-musl-3.8.9/lib -L/nix/store/w0yadj70w7p26b55w1wksvjakggcp140-gmp-with-cxx-static-aarch64-unknown-linux-musl-6.3.0/lib -L/nix/store/xhir0jp756lf96zikn8vrnmhkccnz2za-nettle-static-aarch64-unknown-linux-musl-3.10.1/lib -L/nix/store/2k5k60416i54bjms9jsz0zkc8bj1wjrd-libtasn1-static-aarch64-unknown-linux-musl-4.20.0/lib -L/nix/store/bpisydjj49gh1q66333828wcl6cihkzj-libidn2-static-aarch64-unknown-linux-musl-2.3.7/lib -lunistring -lm -pthread /nix/store/716yg13k1fwx8yx0shvjq99arczm7hqf-glib-static-aarch64-unknown-linux-musl-2.82.4/lib/libglib-2.0.a /nix/store/g2zlc3v36vv24sh33q5s6rkbin8arazj-libsysprof-capture-static-aarch64-unknown-linux-musl-47.2/lib/libsysprof-capture-4.a /nix/store/vrcy71p3020j39lj8gkda8m315f2vkwj-pcre2-static-aarch64-unknown-linux-musl-10.44/lib/libpcre2-8.a -Wl,--end-group
       > /nix/store/xhir0jp756lf96zikn8vrnmhkccnz2za-nettle-static-aarch64-unknown-linux-musl-3.10.1/lib/libhogweed.a(ecc-secp224r1.o): in function `nettle_get_secp_224r1':
       > (.text+0x484): relocation truncated to fit: R_AARCH64_LD64_GOTPAGE_LO15 against symbol `_nettle_secp_224r1' defined in .data.rel.ro section in /nix/store/xhir0jp756lf96zikn8vrnmhkccnz2za-nettle-static-aarch64-unknown-linux-musl-3.10.1/lib/libhogweed.a(ecc-secp224r1.o)
       > /nix/store/688fm2vvrsw00aq47jg0l7f1ldnc6d4s-aarch64-unknown-linux-musl-binutils-2.43.1/bin/aarch64-unknown-linux-musl-ld: (.text+0x484): warning: too many GOT entries for -fpic, please recompile with -fPIC
       > /nix/store/688fm2vvrsw00aq47jg0l7f1ldnc6d4s-aarch64-unknown-linux-musl-binutils-2.43.1/bin/aarch64-unknown-linux-musl-ld: final link failed
       > collect2: error: ld returned 1 exit status
       > [2663/2740] Linking target qemu-armeb
       > [2664/2740] Linking target qemu-hexagon
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/zlwh324krma9ni12g0sm4987mzsi8jyk-qemu-user-static-aarch64-unknown-linux-musl-9.2.2.drv'.
error: 1 dependencies of derivation '/nix/store/4bafaaq3sb56c8xc29zxfx666v563r5a-X-Restart-Triggers-systemd-binfmt.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4lfzxrvvb4gpdq10bpadfrx7lsx5k5pq-nix.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/isdwsi5cf5npqpv7iv0cdyjyl09vphyd-nixos-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0ri391zhfpp9mjar9n3syn9gjdz6yjah-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x2hd1w1ymf66hj99lg1bkg05b61zzr20-nixos-system-amartha-25.05.20250313.573c650.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.13.6, NixOS, 25.05 (Warbler), 25.05.20250313.573c650`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392673
