From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qmltermwidget: Fetch patch to Lomiri's patch series
Date: Sun, 14 Jan 2024 22:36:44 +0000
Message-ID: <275475.rc1451816457@nixpkgs.nixlore.dev>
In-Reply-To: <275475.rc1451809451@nixpkgs.nixlore.dev>
References: <275475@nixpkgs.nixlore.dev> <275475.rc1451809451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275475#discussion_r1451816457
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

> As for the fork getting deleted, I don't plan to do that until the PR is merged & the `fetchpatch` here gets updated (+ prolly some more additional months, until I remember to clean up my forks) so I don't see this as an immediate issue.

though this code could live for a long time -- someone might really like the nixpkgs tarball that has your fork, so if you commit this change as is you can never delete the fork.
