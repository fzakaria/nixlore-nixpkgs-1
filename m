From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Thu, 05 Sep 2024 17:27:57 +0000
Message-ID: <335751.c2332274543@nixpkgs.nixlore.dev>
In-Reply-To: <335751@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#issuecomment-2332274543
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this be fixed as well? https://github.com/tauri-apps/tauri/issues/8679

I think that would be something more for upstream, as the only way we can "fix" this is by applying the patch linked in the issue to each package. I wouldn't consider that in scope for this PR though, and probably not a good idea to do across the board as messing with vendored deps should generally be avoided. For packages that need the patch, they should be able to use it in [`crateOverrides`](https://github.com/NixOS/nixpkgs/blob/4764ce988357a7f7ce0b4a562145977c5efbc712/doc/languages-frameworks/rust.section.md#handling-external-dependencies-handling-external-dependencies) similar to any other Rust package
