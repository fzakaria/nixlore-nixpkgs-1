From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: fix darwin
Date: Sun, 20 Oct 2024 08:49:03 +0000
Message-ID: <329653.c2424740050@nixpkgs.nixlore.dev>
In-Reply-To: <329653@nixpkgs.nixlore.dev>
References: <329653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329653#issuecomment-2424740050
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you provide any logs for the failing builds? As it builds fine on aarch64-darwin here. I'll try x86_64-darwin in a moment.
>
> Actually I naively ran the tool and didn't notice that the PR was targetting staging. I think it failed on darwin because cargo wasn't building.

I see! Yeah, it takes a good while because Rust and Cargo 1.82 are not cached yet on staging-next, but both should build fine :)

I'm still compiling x86_64-darwin:
```
┏━ Dependency Graph:
┃    ┌─ ⏸ xim-parser-0.2.1-x86_64-darwin waiting for 1 ⏵
┃    │           ┌─ ⏸ cargo-build-hook.sh-x86_64-darwin waiting for 1 ⏵
┃    │           │           ┌─ ⏵ llvm-18.1.8-x86_64-darwin (buildPhase) ⏱ 15m39s
┃    │           │        ┌─ ⏸ rustc-1.82.0-x86_64-darwin
┃    │           │     ┌─ ⏸ rustc-wrapper-1.82.0-x86_64-darwin
┃    │           │  ┌─ ⏸ cargo-1.82.0-x86_64-darwin
┃    │           ├─ ⏸ cargo-check-hook.sh-x86_64-darwin
┃    │        ┌─ ⏸ cargo-auditable-0.6.2-x86_64-darwin
┃    │     ┌─ ⏸ auditable-cargo-bootstrap-1.81.0-x86_64-darwin
┃    │  ┌─ ⏸ cargo-1.82.0-x86_64-darwin
┃    ├─ ⏸ xim-ctext-0.3.0-x86_64-darwin
┃ ┌─ ⏸ cargo-vendor-dir-x86_64-darwin
┃ ⏸ zed-editor-0.157.5-x86_64-darwin
```
Edit: Took quite a while to compile through Rosetta, but finished now.
```
┃ ✔ zed-editor-0.157.5-x86_64-darwin ⏱ 1h3m58s
┣━━━ Builds            │ Downloads          │ Host
┃        │ ✔ 330 │     │     │        │     │ localhost
┃        │       │     │     │ ↓ 1308 │     │ https://cache.nixos.org
┗━ ∑ ⏵ 0 │ ✔ 330 │ ⏸ 0 │ ↓ 0 │ ↓ 1308 │ ⏸ 0 │ Finished at 13:55:58 after 3h24m47s

$ file result/Applications/Zed.app/Contents/MacOS/zed
result/Applications/Zed.app/Contents/MacOS/zed: Mach-O 64-bit executable x86_64
```
https://github.com/user-attachments/assets/680a74ab-3643-42db-a43e-969523b6126e

https://github.com/user-attachments/assets/657c670e-a2eb-46f2-9fe8-b8718f086213
