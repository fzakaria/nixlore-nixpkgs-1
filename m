From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicetify-cli: rename bin
Date: Mon, 06 May 2024 15:15:04 +0000
Message-ID: <309570.rc1591161962@nixpkgs.nixlore.dev>
In-Reply-To: <309570.rc1591120642@nixpkgs.nixlore.dev>
References: <309570@nixpkgs.nixlore.dev> <309570.rc1591120642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309570#discussion_r1591161962
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spicetify-cli/package.nix b/pkgs/by-name/sp/spicetify-cli/package.nix
> @@ -28,19 +35,22 @@ buildGoModule rec {
> [...]
> -    $out/bin/spicetify-cli --help > /dev/null
> +    $out/bin/${meta.mainProgram} --help > /dev/null
>    '';
>  
>    passthru.tests.version = testers.testVersion {
>      package = spicetify-cli;
> -    command = "spicetify-cli -v";
> +    command = "${meta.mainProgram} -v";

Actually it looks like we don't need that whole `command = ...` line anyway: https://github.com/NixOS/nixpkgs/pull/309531#discussion_r1591158082.
