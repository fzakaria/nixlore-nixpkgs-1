From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: reformat nix code blocks using `nixfmt-rfc-style`
Date: Wed, 16 Apr 2025 20:35:02 +0000
Message-ID: <397142.c2810705773@nixpkgs.nixlore.dev>
In-Reply-To: <397142@nixpkgs.nixlore.dev>
References: <397142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397142#issuecomment-2810705773
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, thanks for the project.
> 
> I tried running the formatter on everything under `/doc` using the command. It reformatted 86 files in total. Generating the HTML documentation (with `devmode`) still works fine after the changes.

Great!

> Do we want to format everything in one go, or take an incremental approach? If incremental, we might need a way to filter which code blocks to check/format.

This is simply possible to filter by type of code block thanks to the configuration file.
 
> A few thoughts on the tool:
> 
> I tested it on your branch. When a file isn't properly formatted, I get the following error:
> 
> ```
> mdcr --check --config doc/tests/mdcr-config.toml doc
> Error: Code block mismatch detected in: doc/languages-frameworks/gnome.section.md (preset: nixfmt, language: nix)
> ```
> 
>     * Do you think the error message could be improved to help users pinpoint the issue more easily? For example, in the `gnome.section.md` file, there are several code blocks, and it took some time to identify the one causing the error. Maybe including the line number and a diff (e.g., the output from `nixfmt`) could help. Perhaps it is not a huge issue if we want to use it fully automated. Otherwise, improving the errors might be good to help documentation writers.

Of course, the tool is open-source and totally open to improvements, feel free to help me by providing a pull requests in the project.

>     * Also, `--check` stops at the first mismatch. It might be more helpful if it listed all files with unformatted block.

Yes, `--check` is meant to be used in a CI and stop at the first issue. Perhaps what you're looking for is `--dry-run` option.
