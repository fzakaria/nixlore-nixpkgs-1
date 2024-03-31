From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sun, 31 Mar 2024 06:45:30 +0000
Message-ID: <297654.rc1545561098@nixpkgs.nixlore.dev>
In-Reply-To: <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1545561098
X-GitHub-Login: DanielSidhion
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

Mentioning `fetchurl` details will feel confusing here. If this is new information for anyone reading this, chances are very low that they will understand what "`fetchurl` will pass `--insecure` to `curl`" and what "TLS certificate expiration" means.

I'm adapting this to be most understandable to the audience which will find this section relevant.

```suggestion
- `https://` URLs are secure when using the [fake hash method](#sec-pkgs-fetchers-updating-source-hashes-fakehash-method) *only if* you use one of the listed fake hashes.
  If you use any other hash, the download will be exposed to MITM attacks even if you use HTTPS URLs.
```
