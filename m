From: "lovelymono" <lovelymono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: remove xz dep
Date: Sat, 05 Apr 2025 10:10:33 +0000
Message-ID: <396273.c2780643607@nixpkgs.nixlore.dev>
In-Reply-To: <396273@nixpkgs.nixlore.dev>
References: <396273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396273#issuecomment-2780643607
X-GitHub-Login: lovelymono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like typst uses xz that is linked statically (and built from source) since version 0.12:

https://github.com/typst/typst/blob/ea336a6ac71ba9d84da6caa5d64291c87b0bca44/docs/changelog/0.12.0.md?plain=1#L398

https://github.com/alexcrichton/xz2-rs/blob/1a82c40d6d80171b7df328aea43b7054acd10c44/lzma-sys/build.rs#L15

It's also only used when `self-update` feature is enabled, which nixpkgs doesn't. Seems like it's okay to remove it from dependencies.
