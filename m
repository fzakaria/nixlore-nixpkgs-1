From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/tauri: use tauri 2.0 dependencies & new darwin SDK pattern in example
Date: Fri, 22 Nov 2024 19:06:20 +0000
Message-ID: <357148.c2494596197@nixpkgs.nixlore.dev>
In-Reply-To: <357148@nixpkgs.nixlore.dev>
References: <357148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357148#issuecomment-2494596197
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think libsoup is still required, but with libsoup_3 instead of libsoup

webkitgtk_4_1 already [uses it](https://github.com/NixOS/nixpkgs/blob/ecd6e1eed151a8d1a9c81ed0572ec294c6e20397/pkgs/top-level/all-packages.nix#L11192) and [propagates it](https://github.com/NixOS/nixpkgs/blob/ecd6e1eed151a8d1a9c81ed0572ec294c6e20397/pkgs/development/libraries/webkitgtk/default.nix#L202)

> And BTW, should also mention that libayatana-appindicator or libappindicator is required on Linux if the app has the tray-icon feature enabled (see https://github.com/tauri-apps/tauri/blob/f884bae75b3ad8f8debfd29bb05ac9cbc9748c89/crates/tauri-cli/src/interface/rust.rs#L1242-L1267)

This would be better in a separate PR (and was actually missing from the v1 documentation as well). We should also try to avoid LD_LIBRARY_PATH hacks and opt instead of forcing linking through linker args/patching -- as done [here](https://github.com/NixOS/nixpkgs/blob/9d9c9b1bfdf8700ac538f32177189d2496779ae2/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix#L32-L33) for example
