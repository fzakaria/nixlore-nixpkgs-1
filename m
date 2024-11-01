From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: use makeBinaryWrapper to wrap kitty executable
Date: Fri, 01 Nov 2024 11:13:04 +0000
Message-ID: <352795.rc1825709318@nixpkgs.nixlore.dev>
In-Reply-To: <352795.patch.e510e227beaf@nixpkgs.nixlore.dev>
References: <352795@nixpkgs.nixlore.dev> <352795.patch.e510e227beaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352795#discussion_r1825709318
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -85,6 +86,7 @@ buildPythonApplication rec {
>      go_1_23
>      fontconfig
>    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    makeBinaryWrapper

IMO you can do this for Linux, too, as `makeBinaryWrapper` will generally reduce startup time
