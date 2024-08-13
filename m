From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Tue, 13 Aug 2024 21:47:21 +0000
Message-ID: <332612.rc1715967407@nixpkgs.nixlore.dev>
In-Reply-To: <332612.patch.98e9fbb530d5@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.patch.98e9fbb530d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1715967407
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/tests/install-manpage.nix b/pkgs/by-name/in/installShellFiles/tests/install-manpage.nix
> @@ -0,0 +1,23 @@
> [...]
> +  installShellFiles,
> +  runCommandLocal,
> +}:
> +
> +runCommandLocal "install-shell-files--install-manpage"
> +  {
> +    nativeBuildInputs = [ installShellFiles ];
> +    meta.platforms = lib.platforms.all;

Do you need this? I see many other tests that don't have this line.
