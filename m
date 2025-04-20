From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juliaup: init at v1.17.13
Date: Sun, 20 Apr 2025 14:05:15 +0000
Message-ID: <399988.c2817184485@nixpkgs.nixlore.dev>
In-Reply-To: <399988@nixpkgs.nixlore.dev>
References: <399988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399988#issuecomment-2817184485
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the julia binaries installed obviously won't work on a nixos system due to bad elf interpreter (and missing libraries):
```
❯ ./result/bin/julia
Well, this is embarrassing.

Juliaup launcher had a problem and crashed. To help us diagnose the problem you can send us a crash report.

We have generated a report file at "/tmp/report-10d67b7c-3dfc-4bef-9584-b5b37a28418b.toml". Submit an issue or email with the subject of "Juliaup launcher Crash Report" and include the report as an attachment.


To submit the crash report:

https://github.com/JuliaLang/juliaup

We take privacy seriously, and do not perform any automated error collection. In order to improve the software, we rely on people to submit reports.

Thank you kindly!
```
Content of `/tmp/report-10d67b7c-3dfc-4bef-9584-b5b37a28418b.toml`:
```
"name" = "Juliaup launcher"
"operating_system" = "NixOS 25.5.0 [64-bit]"
"crate_version" = "1.17.13"
"explanation" = """
Panic occurred in file 'src/bin/julialauncher.rs' at line 412
"""
"cause" = 'Could not launch Julia. Verify that there is a valid Julia binary at "/home/nickcao/.julia/juliaup/julia-1.11.5+0.x64.linux.gnu/bin/julia".'
"method" = "Panic"
"backtrace" = """
   0:     0x5647b4ff704c - rust_begin_unwind
   1:     0x5647b4e6f06f - core::panicking::panic_fmt::h1df68d570cb2382b
   2:     0x5647b4e8c76b - julia::run_app::hb89d3d27c8d7dbe8
   3:     0x5647b4e8e816 - julia::main::h48ff1873d7597060
   4:     0x5647b4e7c563 - std::sys::backtrace::__rust_begin_short_backtrace::h882e2bc92ba13c3e
   5:     0x5647b4e8f77a - main
   6:     0x7f755be2a47e - __libc_start_call_main
   7:     0x7f755be2a539 - __libc_start_main_impl
   8:     0x5647b4e799a5 - _start
   9:                0x0 - <unresolved>
"""
```
