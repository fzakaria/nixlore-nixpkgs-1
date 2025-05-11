From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pay-respects: modernize
Date: Sun, 11 May 2025 16:37:52 +0000
Message-ID: <406214.rc2083568683@nixpkgs.nixlore.dev>
In-Reply-To: <406214.patch.95f3b07d0685@nixpkgs.nixlore.dev>
References: <406214@nixpkgs.nixlore.dev> <406214.patch.95f3b07d0685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406214#discussion_r2083568683
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pay-respects/package.nix b/pkgs/by-name/pa/pay-respects/package.nix
> @@ -2,25 +2,31 @@
> [...]
>    cargoHash = "sha256-TJP+GPkXwPvnBwiF0SCkn8NGz/xyrYjbUZKCbUUSqHQ=";
>  
> +  nativeCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;
> +
>    meta = {
>      description = "Terminal command correction, alternative to `thefuck`, written in Rust";

Nit: (really optional) if it isn't too much of a bother, could you remove the backticks from the description? I made an oops when I added them and didn't realise that search.nixos.org doesn't parse markdown in the description. (only in the longDescription)
