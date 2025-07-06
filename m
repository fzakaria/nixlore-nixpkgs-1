From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpm-aider: init at 1.2.0
Date: Sun, 06 Jul 2025 07:00:56 +0000
Message-ID: <422791.rc2188064965@nixpkgs.nixlore.dev>
In-Reply-To: <422791.rc2187745741@nixpkgs.nixlore.dev>
References: <422791@nixpkgs.nixlore.dev> <422791.rc2187745741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422791#discussion_r2188064965
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpm-aider/package.nix b/pkgs/by-name/mc/mcpm-aider/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  postFixup = ''
> +    wrapProgram $out/bin/mcpm-aider \
> +      --set NODE_ENV production \
> +      --prefix PATH : ${lib.makeBinPath [ python3 ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "A command-line tool for managing MCP servers in Claude App and for use with aider";

Nah, `command-line` should remain. A user has the right to know whether to expect GUI or CLI/TUI
