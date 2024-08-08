From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Thu, 08 Aug 2024 04:57:44 +0000
Message-ID: <332957.c2274952979@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2274952979
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that a simple list of `patches` won't work on bumping `Cargo.lock` dependencies as cargo vendoring happens before the `patchPhase`. This is quite surprising to me, but it is the documented behavior: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md. A possible workaround is to use `applyPatches` to patch `src` up front; see e.g. https://github.com/NixOS/nixpkgs/pull/333143/files.

**Update:** please see Sandro's comment below on `cargoPatches`, I didn't know it exists!
