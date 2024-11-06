From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-sessionx: init at 0-unstable-2024-09-22
Date: Wed, 06 Nov 2024 14:28:03 +0000
Message-ID: <343755.rc1831113935@nixpkgs.nixlore.dev>
In-Reply-To: <343755.patch.a21afd414245@nixpkgs.nixlore.dev>
References: <343755@nixpkgs.nixlore.dev> <343755.patch.a21afd414245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343755#discussion_r1831113935
X-GitHub-Login: Aleksanaa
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

```suggestion
      description = "Tmux session manager, with preview, fuzzy finding, and MORE";
```
