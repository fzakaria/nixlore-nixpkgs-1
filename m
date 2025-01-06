From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-sessionx: init at 0-unstable-2024-09-22
Date: Mon, 06 Jan 2025 17:58:15 +0000
Message-ID: <343755.rc1904466039@nixpkgs.nixlore.dev>
In-Reply-To: <343755.patch.a21afd414245@nixpkgs.nixlore.dev>
References: <343755@nixpkgs.nixlore.dev> <343755.patch.a21afd414245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343755#discussion_r1904466039
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -791,6 +791,44 @@ in rec {
> [...]
> +    nativeBuildInputs = [ pkgs.makeWrapper ];
> +    postPatch = ''
> +      substituteInPlace sessionx.tmux \
> +        --replace "\$CURRENT_DIR/scripts/sessionx.sh" "$out/share/tmux-plugins/sessionx/scripts/sessionx.sh"
> +      substituteInPlace scripts/sessionx.sh \
> +        --replace "/tmux-sessionx/scripts/preview.sh" "$out/share/tmux-plugins/sessionx/scripts/preview.sh"
> +      substituteInPlace scripts/sessionx.sh \
> +        --replace "/tmux-sessionx/scripts/reload_sessions.sh" "$out/share/tmux-plugins/sessionx/scripts/reload_sessions.sh"

```suggestion
      substituteInPlace sessionx.tmux \
        --replace-fail "\$CURRENT_DIR/scripts/sessionx.sh" "$out/share/tmux-plugins/sessionx/scripts/sessionx.sh"
      substituteInPlace scripts/sessionx.sh \
        --replace-fail "/tmux-sessionx/scripts/preview.sh" "$out/share/tmux-plugins/sessionx/scripts/preview.sh"
      substituteInPlace scripts/sessionx.sh \
        --replace-fail "/tmux-sessionx/scripts/reload_sessions.sh" "$out/share/tmux-plugins/sessionx/scripts/reload_sessions.sh"
```
`--replace` is deprecated. Using `-fail` ensures the build will fail if the text to be replaced is no longer present.

Also the commit message should match the PR title. (sessionx -> tmux-sessionx)
