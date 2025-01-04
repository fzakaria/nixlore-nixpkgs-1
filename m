From: "okwilkins" <okwilkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-sessionx: init at 0-unstable-2024-09-22
Date: Sat, 04 Jan 2025 18:39:51 +0000
Message-ID: <343755.rc1903137434@nixpkgs.nixlore.dev>
In-Reply-To: <343755.rc1831113935@nixpkgs.nixlore.dev>
References: <343755@nixpkgs.nixlore.dev> <343755.rc1831113935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343755#discussion_r1903137434
X-GitHub-Login: okwilkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -771,6 +771,43 @@ in rec {
> [...]
> +      wrapProgram $target/scripts/preview.sh \
> +        --prefix PATH : ${with pkgs; lib.makeBinPath [ coreutils gnugrep gnused ]}
> +      chmod +x $target/scripts/reload_sessions.sh
> +      wrapProgram $target/scripts/reload_sessions.sh \
> +        --prefix PATH : ${with pkgs; lib.makeBinPath [ coreutils gnugrep gnused ]}
> +    '';
> +    meta = {
> +      description = "A Tmux session manager, with preview, fuzzy finding, and MORE";

Thanks for this, I won't change as this is the description of the Tmux session package on Github + the English makes more sense the way it was originally.
