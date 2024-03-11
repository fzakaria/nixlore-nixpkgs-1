From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netscanner: init at 0.4.1
Date: Mon, 11 Mar 2024 03:26:59 +0000
Message-ID: <294899.c1987570364@nixpkgs.nixlore.dev>
In-Reply-To: <294899@nixpkgs.nixlore.dev>
References: <294899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294899#issuecomment-1987570364
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When runing the program, it always crashes for me:

Without sudo:
```
thread panicked while processing panic. aborting.
```
```
$ sudo nix run github:NotAShelf/nixpkgs/init-netscanner#netscanner
Well, this is embarrassing.

netscanner had a problem and crashed. To help us diagnose the problem you can send us a crash report.

We have generated a report file at "/tmp/report-0d015711-17fa-4086-a435-189726d7d20b.toml". Submit an issue or email with the subject of "netscanner Crash Report" and include the report as an attachment.

- Authors: Chleba <chlebik@gmail.com>

We take privacy seriously, and do not perform any automated error collection. In order to improve the software, we rely on people to submit reports.

Thank you kindly!
The application panicked (crashed).
Message:  called `Option::unwrap()` on a `None` value
Location: src/components/interfaces.rs:103

This is a bug. Consider reporting it at https://github.com/Chleba/netscanner
```
Report:
```
"name" = "netscanner"
"operating_system" = "NixOS 24.5.0 [64-bit]"
"crate_version" = "0.4.0"
"explanation" = """
Panic occurred in file 'src/components/interfaces.rs' at line 103
"""
"cause" = "called `Option::unwrap()` on a `None` value"
"method" = "Panic"
"backtrace" = """

   0: 0x556b9364e3b3 - core::panicking::panic::h457defa9287ba8c7
   1: 0x556b936aa4c3 - <netscanner::components::interfaces::Interfaces as netscanner::components::Component>::draw::hd14d3c3fd1a9b21a
   2: 0x556b936cdb61 - ratatui::terminal::terminal::Terminal<B>::draw::h56f25c1c573b44ca
   3: 0x556b936ab709 - netscanner::main::{{closure}}::h6e39ddec07c5faad
   4: 0x556b936a52dd - tokio::runtime::park::CachedParkThread::block_on::h43bc20f1c5b4d514
   5: 0x556b9369eb48 - netscanner::main::h3ab1aa40d09f4845
   6: 0x556b936bd373 - std::sys_common::backtrace::__rust_begin_short_backtrace::hbc6a0fda186c2fc8
   7: 0x556b9367d38d - std::rt::lang_start::{{closure}}::h195f367de5eed3f0
   8: 0x556b93a0b354 - std::panicking::try::h45c8379f4866ecc7
   9: 0x556b93a05405 - std::rt::lang_start_internal::hf358ddc7f05da9a0
  10: 0x556b9369ed65 - main
  11: 0x7f80fc27f0ce - __libc_start_call_main
  12: 0x7f80fc27f189 - __libc_start_main@GLIBC_2.2.5
  13: 0x556b9364ec15 - _start
  14:        0x0 - <unresolved>"""
```
I am running this on x86_64 Nixos, plasma6 konsole with zsh.
