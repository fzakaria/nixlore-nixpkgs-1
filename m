From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: revise Darwin SDK documentation
Date: Sun, 03 Nov 2024 17:35:16 +0000
Message-ID: <353439.rc1827029039@nixpkgs.nixlore.dev>
In-Reply-To: <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
References: <353439@nixpkgs.nixlore.dev> <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353439#discussion_r1827029039
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -140,81 +118,61 @@ Some common issues when packaging software for Darwin:
> [...]
>  
> -  - libiconv
> -  - libresolv
> -  - libsbuf
> +#### How to use libiconv on Darwin
>  
> -  Other common libraries are available in Darwin-specific versions with modifications from Apple. Note that these packages may be made the default on Darwin in the future.
> +The libiconv package is included in the SDK by default along with libresolv and libsbuf. You do not need to do anything to use these packages. They are available automatically. If your derivation needs the `iconv` binary, add the `libiconv` package to your `nativeBuildInputs` (or `nativeCheckInputs` for tests).

Not sure this section is necessary any more, as it is the assumption from the other platforms we support that `libiconv` is necessary. It could go under a more general “migration from the old pattern” heading along with the `apple_sdk` stuff, perhaps.

We should maybe have an earlier mention of things like CUPS that are part of the upstream SDK but need specifying explicitly with Nixpkgs though?
