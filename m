From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wttrbar crashes
Date: Mon, 21 Oct 2024 19:08:57 +0000
Message-ID: <350310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350310
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
wttrbar crashes without obvious reason.

### Steps To Reproduce
Steps to reproduce the behavior:
```
› RUST_BACKTRACE=full wttrbar 
thread 'main' panicked at src/main.rs:61:64:
called `Result::unwrap()` on an `Err` value: reqwest::Error { kind: Decode, source: Error("expected value", line: 1, column: 1) }
stack backtrace:
   0:     0x556cb6309657 - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::h4886110ae7835fd2
   1:     0x556cb633e430 - core::fmt::write::h6fab83f0f5bc0c8f
   2:     0x556cb6322595 - std::io::Write::write_fmt::h64824cb874054607
   3:     0x556cb6309424 - std::sys_common::backtrace::print::hb8fea9d041077138
   4:     0x556cb6309f97 - std::panicking::default_hook::{{closure}}::hc60f0f690c67943c
   5:     0x556cb6309cf7 - std::panicking::default_hook::h56281bcc5d6e2f17
   6:     0x556cb630a508 - std::panicking::rust_panic_with_hook::hd61e30fe5971d187
   7:     0x556cb630a3ea - std::panicking::begin_panic_handler::{{closure}}::h95d2684e28f89fd2
   8:     0x556cb6309886 - std::sys_common::backtrace::__rust_end_short_backtrace::h48780d898316fff8
   9:     0x556cb630a134 - rust_begin_unwind
  10:     0x556cb6069e65 - core::panicking::panic_fmt::hdb89b5c14a056cec
  11:     0x556cb606a393 - core::result::unwrap_failed::h850510ea6c159887
  12:     0x556cb606e521 - wttrbar::main::hd9f0aef61c545152
  13:     0x556cb6080f93 - std::sys_common::backtrace::__rust_begin_short_backtrace::he724da691341b619
  14:     0x556cb60863a9 - std::rt::lang_start::{{closure}}::hb56ee3c8a837dceb
  15:     0x556cb630a034 - std::panicking::try::ha86251cf5daa9bea
  16:     0x556cb62fdcab - std::rt::lang_start_internal::ha6a51778162f8d22
  17:     0x556cb606ee65 - main
  18:     0x7ff65ddc210e - __libc_start_call_main
  19:     0x7ff65ddc21c9 - __libc_start_main@@GLIBC_2.34
  20:     0x556cb606a7a5 - _start
  21:                0x0 - <unknown>

› wttrbar --help
A simple but detailed weather indicator for Waybar using wttr.in

Usage: wttrbar [OPTIONS]

Options:
      --main-indicator <MAIN_INDICATOR>
          decide which current_conditions key will be shown on waybar [default: temp_C]
      --custom-indicator <CUSTOM_INDICATOR>
          optional expression that will be shown instead of main indicator. current_conditions keys surrounded by {} can be used. example:
          "{ICON}{temp_C}({FeelsLikeC})" will be transformed to "text":"🌧️0(-4)" in output
      --date-format <DATE_FORMAT>
          formats the date next to the days. see https://docs.rs/chrono/latest/chrono/format/strftime/index.html [default: %Y-%m-%d]
      --location <LOCATION>
          pass a specific location to wttr.in
      --vertical-view
          shows the icon on the first line and temperature in a new line
      --hide-conditions
          show a shorter description next to each hour, like 7° Mist instead of 7° Mist, Overcast 81%, Sunshine 17%, Frost 15%
      --ampm
          display time in AM/PM format
      --fahrenheit
          use fahrenheit instead of celsius
  -m, --mph
          use mph instead of km/h for wind speed
  -l, --lang <LANG>
          language to use [possible values: en, de, pl, ru, tr, fr, be, zh, es]
  -h, --help
          Print help
```
### Expected behavior
Not crashing immediately. :smile:

### Notify maintainers
@khaneliman

### Metadata
```console
› nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2, NixOS, 24.05 (Uakari), 24.05.20241019.a9b86fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/lbqj1cndic4121whnx8xm0jgb1c8x4xx-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350310
