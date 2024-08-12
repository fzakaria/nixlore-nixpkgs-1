From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kakoune-lsp: 16.0.0 -> 17.1.1
Date: Mon, 12 Aug 2024 20:13:13 +0000
Message-ID: <302761.rc1714316262@nixpkgs.nixlore.dev>
In-Reply-To: <302761.patch.fd77255de410@nixpkgs.nixlore.dev>
References: <302761@nixpkgs.nixlore.dev> <302761.patch.fd77255de410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302761#discussion_r1714316262
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kakoune-lsp/Hardcode-perl.patch b/pkgs/by-name/ka/kakoune-lsp/Hardcode-perl.patch
> @@ -0,0 +1,51 @@
> [...]
> +     evaluate-commands %sh{
> +-        if ! command -v perl > /dev/null; then
> +-            printf "fail %{'perl' must be installed to use the 'lsp-menu' command}"
> +-            exit
> +-        fi
> +         echo >$kak_command_fifo "echo -to-file $kak_response_fifo -quoting kakoune -- %reg{a}"
> +-        perl < $kak_response_fifo -we '
> ++        @perl@ < $kak_response_fifo -we '

Preference: I'd prefer if this were `@perl@/bin/perl` so that the `substituteAll` would just be `inherit perl`.
