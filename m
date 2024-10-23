From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform documentation for the new Darwin SDK pattern
Date: Wed, 23 Oct 2024 02:15:23 +0000
Message-ID: <350395.rc1811669480@nixpkgs.nixlore.dev>
In-Reply-To: <350395.rc1811613987@nixpkgs.nixlore.dev>
References: <350395@nixpkgs.nixlore.dev> <350395.rc1811613987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350395#discussion_r1811669480
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -46,22 +46,189 @@ Some common issues when packaging software for Darwin:
> [...]
> +  - libsbuf
> +
> +  Other common libraries are available in Darwin-specific versions with modifications from Apple. Note that these packages may be made the default on Darwin in the future.
> +
> +  - ICU (compatible with the top-level icu package, but it also provides `libicucore.B.dylib` with an ABI compatible with the Darwin system version)
> +  - libpcap (compatible with the top-level libpcap, but it includes Darwin-specific extensions)
> +
> +- There are two legacy patterns that are being phased out. These patterns were used in the past to change the SDK version. They have been reimplemented to use the `apple-sdk` packages.

I added a section on the legacy SDKs and their frameworks along with guidance on how to migrate if you were depending on internal details (such as the filesystem location of frameworks).
