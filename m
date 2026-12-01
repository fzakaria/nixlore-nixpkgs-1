From: "re1n0" <re1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Tue, 01 Dec 2026 19:55:47 +0000
Message-ID: <376299.rc4760087119@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc4759469414@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc4759469414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r4760087119
X-GitHub-Login: re1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -501,6 +501,162 @@ Version 3 is the minimum supported value. Versions 1 and 2 were removed in the 2
> [...]
> +
> +  nativeBuildInputs = [
> +    bun.configHook
> +  ];
> +
> +  bunDeps = bun.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "..."; # clear this and generate a new one

> If this is left completely empty, shouldn't nix assume a fake hash? Or does that only apply to certain fetchers?

I'm pretty certain that some fetchers require one to provide fake hash because they don't assume that for an empty field.
