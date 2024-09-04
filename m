From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Wed, 04 Sep 2024 18:34:51 +0000
Message-ID: <335751.rc1744253080@nixpkgs.nixlore.dev>
In-Reply-To: <335751.rc1742346844@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.rc1742346844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1744253080
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/tauri.section.md b/doc/hooks/tauri.section.md
> @@ -0,0 +1,108 @@
> +# cargo-tauri.hook {#tauri-hook}
> +
> +[Tauri](https://tauri.app/) is a framework for building smaller, faster, and
> +more secure desktop applications with a web frontend
> +
> +In Nixpkgs, `cargo-tauri.hook` overrides the default build and install phases.

> I'm a little surprised that there isn't an override for check phase.

AFAIK Tauri doesn't have any official/primary testing tool, only APIs exposed that can be used in basically any library. This makes it pretty hard to make any assumptions about what individual projects will be doing, so I would much rather move that responsibility over to other hooks -- sort of like we do with the Node fetchers/configuration hooks

I think `cargo test` will also cover most projects as a default realistically :p
