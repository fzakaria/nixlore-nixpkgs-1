From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/fetchers: document downloadToTemp for fetchurl
Date: Thu, 15 Feb 2024 08:18:32 +0000
Message-ID: <288762.rc1490583000@nixpkgs.nixlore.dev>
In-Reply-To: <288762.patch.18342d0adafd@nixpkgs.nixlore.dev>
References: <288762@nixpkgs.nixlore.dev> <288762.patch.18342d0adafd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288762#discussion_r1490583000
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -80,6 +80,10 @@ stdenv.mkDerivation {
>  
>  The main difference between `fetchurl` and `fetchzip` is in how they store the contents. `fetchurl` will store the unaltered contents of the URL within the Nix store. `fetchzip` on the other hand, will decompress the archive for you, making files and directories directly accessible in the future. `fetchzip` can only be used with archives. Despite the name, `fetchzip` is not limited to .zip files and can also be used with any tarball.
>  
> +- `downloadToTemp`: defaults to false. If true, saves the source under
> +  `$TMPDIR/file`, to be used in conjunction with `postFetch`...
> +- `postFetch`: postprocess the downloaded archive

Can you add some more text explaining that these are only applicable to `fetchurl`, and not `fetchzip`? The section this text is in talks about both, and the paragraph just before this ends talking about `fetchzip`, so this new text is definitely confusing as-is.

Regarding the documentation for `downloadToTemp`, I think documenting that it saves to `$TMPDIR/file` might not be a good idea to avoid people directly using that value in their code. It might be best to document that the temporary file path will be at `$downloadedFile`.
Also, can you add more text explaining `postFetch`? What type is it? How do you use it? The documentation in the code for `postFetch` is more descriptive, you can use it as a starting point.
