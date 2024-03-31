From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sun, 31 Mar 2024 11:33:13 +0000
Message-ID: <297654.rc1545624577@nixpkgs.nixlore.dev>
In-Reply-To: <297654.rc1545561098@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.rc1545561098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1545624577
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -70,28 +126,32 @@ fetchurl {
> [...]
> +- `http://` URLs are not secure to prefetch hashes.
> +
> +- Upstream hashes should be obtained via a secure protocol.
> +
> +- `https://` URLs are secure when using `nix-prefetch-*` or for upstream hashes.
> +
> +- `https://` URLs are secure relying on "trust on first use" *only if* you use one of the listed fake hashes.
> +  If you use any other hash, `fetchurl` will pass `--insecure` to `curl` and may then degrade to HTTP in case of TLS certificate expiration.

No, security-related information should be concrete. This smudges away the facts. We can be a bit more clear and say

> will pass `--insecure` to the underlying call to` curl`
