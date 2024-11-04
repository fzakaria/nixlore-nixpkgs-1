From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: revise Darwin SDK documentation
Date: Mon, 04 Nov 2024 23:39:22 +0000
Message-ID: <353439.rc1828539966@nixpkgs.nixlore.dev>
In-Reply-To: <353439.rc1827029039@nixpkgs.nixlore.dev>
References: <353439@nixpkgs.nixlore.dev> <353439.rc1827029039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353439#discussion_r1828539966
X-GitHub-Login: reckenrode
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

Also, I added libutil to the documentation. If it makes more sense, I can split it out into the separate libutil commit that symlinks the dylib, but I’d like to leave it here for review until this is fully iterated and ready.
