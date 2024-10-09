From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hyprland: 0.43.0 -> 0.44.0, hyprpicker: 0.3.0 -> 0.4.1
Date: Wed, 09 Oct 2024 08:18:16 +0000
Message-ID: <346906.rc1793081115@nixpkgs.nixlore.dev>
In-Reply-To: <346906.rc1792709004@nixpkgs.nixlore.dev>
References: <346906@nixpkgs.nixlore.dev> <346906.rc1792709004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346906#discussion_r1793081115
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
> @@ -45,30 +46,52 @@
> [...]
> +
> +  info = fromJSON (readFile ./info.json);
> +
> +  # possibility to add more adapters in the future, such as keepDebugInfo,
> +  # which would be controlled by the `debug` flag
> +  adapters = flatten [
> +    stdenvAdapters.useMoldLinker
> +  ];

Leftover from a previous attempt at also adding `(optional debug keepDebugInfo)`. I will remove it.
