From: "Simon-Laux" <Simon-Laux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-tauri: init at 2.25.3
Date: Tue, 02 Jun 2026 20:24:06 +0000
Message-ID: <398998.c4606713893@nixpkgs.nixlore.dev>
In-Reply-To: <398998@nixpkgs.nixlore.dev>
References: <398998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398998#issuecomment-4606713893
X-GitHub-Login: Simon-Laux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, I don't know whether it's worth to mention in the package or make it an option but this app puts its .desktop file into ~/.config/autostart/ 😅

It is an option in the settings screen in the app. Would be cool to also expose it in the nix config, but if you system-install it users may want to set it differently themselves, so I'm leaning towards the mention over the option for now to avoid complexity.

Anyway what's missing for this PR to be merged? Waiting for the next release? https://github.com/deltachat/deltachat-desktop/pull/6427
Also, may make sense to mention that this version is experimental and has missing features such as location streaming and calls.

Update: just tried to install it with this command
```
nix profile add github:dotlambda/nixpkgs/deltachat-tauri#deltachat-tauri
```
But it does not work for me because some crates fail downloading (each invocation it is a different one, maybe some rate limit? Or maybe this is something already fixed, and we just need to rebase this branch?)
```
Exception: Failed to fetch file from https://crates.io/api/v1/crates/atk-sys/0.18.2/download. Status code: 403
Exception: Failed to fetch file from https://crates.io/api/v1/crates/crunchy/0.2.4/download. Status code: 403
Exception: Failed to fetch file from https://crates.io/api/v1/crates/addr2line/0.25.1/download. Status code: 403
Exception: Failed to fetch file from https://crates.io/api/v1/crates/cargo_metadata/0.19.2/download. Status code: 403
Exception: Failed to fetch file from https://crates.io/api/v1/crates/atk-sys/0.18.2/download. Status code: 403
```
