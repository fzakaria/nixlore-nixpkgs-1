From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qmltermwidget: Fetch patch to Lomiri's patch series
Date: Sun, 14 Jan 2024 22:20:50 +0000
Message-ID: <275475.rc1451814096@nixpkgs.nixlore.dev>
In-Reply-To: <275475.rc1451809451@nixpkgs.nixlore.dev>
References: <275475@nixpkgs.nixlore.dev> <275475.rc1451809451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275475#discussion_r1451814096
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qmltermwidget/default.nix b/pkgs/development/libraries/qmltermwidget/default.nix
> @@ -38,6 +38,14 @@ stdenv.mkDerivation {
>        hash = "sha256-1GjC2mdfP3NpePDWZaT8zvIq3vwWIZs+iQ9o01iQtD4=";
>      })
>  
> +    # A fix to the above series of patches, to fix a crash in lomiri-terminal-app
> +    # Remove (and update the above fetchpatch) when https://github.com/gber/qmltermwidget/pull/1 merged
> +    (fetchpatch {
> +      name = "0002-qmltermwidget-Mark-ColorSchemeManager-singleton-as-C++-owned.patch";
> +      url = "https://github.com/gber/qmltermwidget/pull/1/commits/f3050bda066575eebdcff70fc1c3a393799e1d6d.patch";

i delete my forks regularly so i prefer the repo to match the origin -- i think it is easier to get reviewed  as the patch will match the origin even if it doesn't provide any additional assurances... (not asking for any changes here)

https://github.com/NixOS/nixpkgs/pull/268449#discussion_r1398348510 is the comment i got about the stability of `pulls/commits` url and i thought there was some best practices i read about using the `commit` one but can't locate it -- i apologize if this is all an urban legend.
