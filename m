From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix plugins.addPlugins
Date: Mon, 16 Jun 2025 13:27:29 +0000
Message-ID: <417186.rc2150011652@nixpkgs.nixlore.dev>
In-Reply-To: <417186.rc2149856811@nixpkgs.nixlore.dev>
References: <417186@nixpkgs.nixlore.dev> <417186.rc2149856811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417186#discussion_r2150011652
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/plugins/default.nix b/pkgs/applications/editors/jetbrains/plugins/default.nix
> @@ -137,6 +137,11 @@ in
>              for exe in $out/bin/${meta.mainProgram}*; do
>                if [[ -x "$exe" ]]; then
>                  substituteInPlace $(realpath "$exe") --replace-warn '${ide.outPath}' $out
> +
> +                sh_file="$(realpath "$exe").sh"
> +                if [[ -f "$sh_file" ]]; then
> +                  substituteInPlace "$sh_file" --replace-warn '${ide.outPath}' $out
> +                fi

All correct, yes!
