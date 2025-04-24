From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl2505: mention addition of `goSum` to `buildGoModule`
Date: Thu, 24 Apr 2025 06:15:06 +0000
Message-ID: <401225.rc2057621726@nixpkgs.nixlore.dev>
In-Reply-To: <401225.patch.f5d220cccd1a@nixpkgs.nixlore.dev>
References: <401225@nixpkgs.nixlore.dev> <401225.patch.f5d220cccd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401225#discussion_r2057621726
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -149,6 +149,8 @@
>  
>  - `buildGoPackage` has been removed. Use `buildGoModule` instead. See the [Go section in the nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#sec-language-go) for details.
>  
> +- `buildGoModule` now supports a `goSum` attribute (`null` by default) to optionally provide a path to `go.sum` and enabling rebuilds when the file changes for better reproducibility

I thinks this needs more explanation. Why does it provide better reproducibility? (I don't think it does in the sense of reproducible builds).

The way I understood it, the problem that `goSum` solves is the detection of stale FOD hashes.
