From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: fix splicing for rust hooks
Date: Sat, 01 Mar 2025 18:33:25 +0000
Message-ID: <369424.c2692358026@nixpkgs.nixlore.dev>
In-Reply-To: <369424@nixpkgs.nixlore.dev>
References: <369424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369424#issuecomment-2692358026
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@szlend: This makes sense.

I had some time to explore a bit also. Can confirm that the issue is that `cc-rs` is getting confused about what target to build for. `tree-sitter` is both a runtime dependency and a build time dependency, so it needs to be built twice.
