From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sun, 31 Mar 2024 06:36:01 +0000
Message-ID: <297654.rc1545559849@nixpkgs.nixlore.dev>
In-Reply-To: <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1545559849
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -70,28 +126,32 @@ fetchurl {
> [...]
> -For most cases, it is recommended to use the method illustrated above to figure out the appropriate hash to use in a fetcher:
> -set the `hash` attribute to an empty string, try to build the derivation, and then copy the hash given by the error message.
> +## Obtaining hashes securely {#sec-pkgs-fetchers-secure-hashes}
>  
> -Remember to set the `hash` attribute to an empty string whenever you update fetcher parameters and expect the content to change!
> -:::
> +Let's say Man-in-the-Middle (MITM) sits close to your network.
> +Then instead of fetching source you can fetch malware, and instead of the actual source hash, you get the hash of malware.

```suggestion
It's always a good idea to avoid Man-in-the-Middle (MITM) attacks when downloading source contents.
Otherwise, you could unknowingly download malware instead of the intended source, and instead of the actual source hash, you'll end up using the hash of malware.
```
