From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slack: 4.42.120 -> 4.44.59
Date: Thu, 15 May 2025 10:19:51 +0000
Message-ID: <404906.rc2090838527@nixpkgs.nixlore.dev>
In-Reply-To: <404906.rc2090712617@nixpkgs.nixlore.dev>
References: <404906@nixpkgs.nixlore.dev> <404906.rc2090712617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404906#discussion_r2090838527
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slack/package.nix b/pkgs/by-name/sl/slack/package.nix
> @@ -173,47 +172,44 @@ let
> [...]
> +      substituteInPlace $out/share/applications/slack.desktop \
> +        --replace-fail /usr/bin/ $out/bin/ \
> +        --replace-fail /usr/share/pixmaps/slack.png slack \
> +        --replace-fail bin/slack "bin/slack -s"
> +
> +      # Prevent Un-blacklist pipewire integration to enable screen sharing on wayland.
> +      # https://github.com/flathub/com.slack.Slack/issues/101#issuecomment-1807073763
> +      sed -i -e 's/,"WebRTCPipeWireCapturer"/,"LebRTCPipeWireCapturer"/' $out/lib/slack/resources/app.asar

I guess the fix was just copy pasted from the linked issue: 5f6b9d7b7dc6d3631688f3aa071d0a893f4fbfa6
