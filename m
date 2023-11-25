From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: take header and footer on CLI
Date: Sat, 25 Nov 2023 14:59:48 +0000
Message-ID: <269905.rc1405132820@nixpkgs.nixlore.dev>
In-Reply-To: <269905.patch.98ba0aed731d@nixpkgs.nixlore.dev>
References: <269905@nixpkgs.nixlore.dev> <269905.patch.98ba0aed731d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269905#discussion_r1405132820
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
> @@ -287,18 +288,27 @@ class ManpageConverter(BaseConverter[OptionsManpageRenderer]):
>      _links_in_last_description: Optional[list[str]] = None
>  
>      def __init__(self, revision: str,
> +                 header: Path | None,
> +                 footer: Path | None,

we'd prefer if these were already `List[str]` instead of `Path`, with the driver loading and splitting paths given to the CLI. that should be easier to exten in the future if we e.g. decided to provide headers/footers not as mandoc fragments but as special markdown files that render to the header/footer (and removing the defaults that are in place now)
