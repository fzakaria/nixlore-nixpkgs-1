From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bug: gpustat executate failure
Date: Wed, 26 Jun 2024 12:07:53 +0000
Message-ID: <322629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322629
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
direct execution error

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p
2. gpustat

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
```
➜  nix-shell -p gpustat    
this path will be fetched (3.65 MiB download, 14.19 MiB unpacked):
  /nix/store/zmpm0irzqxzrrjrk38pfdl2fndfcwy5f-gpustat-0.1.5
copying path '/nix/store/zmpm0irzqxzrrjrk38pfdl2fndfcwy5f-gpustat-0.1.5' from 'https://mirror.sjtu.edu.cn/nix-channels/store'...

[nix-shell:~/nixpkgs]$ gpustat
thread 'main' panicked at src/data/mod.rs:17:33:
called `Result::unwrap()` on an `Err` value: LibloadingError(DlOpen { desc: "libnvidia-ml.so: cannot open shared object file: No such file or directory" })
stack backtrace:
   0:     0x557ec6c59bd5 - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::h4a5853078ed6ad5e
   1:     0x557ec6c9eb0c - core::fmt::write::hcb5164cc0001627e
   2:     0x557ec6c596e5 - std::io::Write::write_fmt::h4f047c3956a46825
   3:     0x557ec6c599a4 - std::sys_common::backtrace::print::h33b76037fd95b2fe
   4:     0x557ec6c69403 - std::panicking::default_hook::{{closure}}::hd7fd2e4913eae4ac
   5:     0x557ec6c6915a - std::panicking::default_hook::h13a9a2eb684db87c
   6:     0x557ec6c6988d - std::panicking::rust_panic_with_hook::hda39260d38680d2a
   7:     0x557ec6c5a242 - std::panicking::begin_panic_handler::{{closure}}::h150d47ece314bd47
   8:     0x557ec6c59de6 - std::sys_common::backtrace::__rust_end_short_backtrace::hf5ef31e5afaaca81
   9:     0x557ec6c69584 - rust_begin_unwind
  10:     0x557ec6595925 - core::panicking::panic_fmt::h9a659e19ee4930b5
  11:     0x557ec6595863 - core::result::unwrap_failed::h41e1e19f38ed1e8d
  12:     0x557ec65a7da3 - gpustat::data::GpuMonitoringData::new::h0362a001f67fb03e
  13:     0x557ec65b06fe - core::ops::function::FnOnce::call_once{{vtable.shim}}::ha1451160fa74444d
  14:     0x557ec6712912 - <alloc::boxed::Box<F,A> as core::ops::function::FnOnce<Args>>::call_once::he3aaf47a8205eb6f
  15:     0x557ec66ff244 - eframe::native::glow_integration::GlowWinitApp::init_run_state::h61358d110b771b45
  16:     0x557ec67038c6 - <eframe::native::glow_integration::GlowWinitApp as eframe::native::winit_integration::WinitApp>::on_event::had23fc78bbba5ef0
  17:     0x557ec65ec792 - core::ops::function::impls::<impl core::ops::function::FnMut<A> for &mut F>::call_mut::h8a27ff03e2c70f30
  18:     0x557ec6675c69 - winit::platform_impl::platform::wayland::event_loop::EventLoop<T>::pump_events::h729c6b198b9ae741
  19:     0x557ec666e77b - winit::platform_impl::platform::EventLoop<T>::run_on_demand::hdf1eb688fa533957
  20:     0x557ec65fb78e - eframe::run_native::h4a9c276b598ca5ac
  21:     0x557ec65b23ac - gpustat::gui::run_gpu_app::haad21da3e10e27b4
  22:     0x557ec65b83d3 - std::sys_common::backtrace::__rust_begin_short_backtrace::h1c274de0fac34b53
  23:     0x557ec65bcc89 - std::rt::lang_start::{{closure}}::hfb20ff949e3632fb
  24:     0x557ec6c69484 - std::panicking::try::h9134436c64049e5f
  25:     0x557ec6c4de9b - std::rt::lang_start_internal::hf4417b67ea9bae52
  26:     0x557ec65bcc75 - main
  27:     0x7f4a3016810e - __libc_start_call_main
  28:     0x7f4a301681c9 - __libc_start_main@@GLIBC_2.34
  29:     0x557ec6595e35 - _start
  30:                0x0 - <unknown>
```
### Additional context
Add any other context about the problem here.

### Notify maintainers
@arduano

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
[nix-shell:~/nixpkgs]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/kjhgwsnn7wkacncxhrcgc4mx0v82kbdf-nix-info
copying path '/nix/store/kjhgwsnn7wkacncxhrcgc4mx0v82kbdf-nix-info' from 'https://mirror.sjtu.edu.cn/nix-channels/store'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.34, NixOS, 24.05 (Uakari), 24.05.20240619.dd457de`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/home/jacky/.nix-defexpr/channels/nixpkgs`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322629
