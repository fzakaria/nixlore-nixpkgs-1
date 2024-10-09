From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hyprland: 0.43.0 -> 0.44.0, hyprpicker: 0.3.0 -> 0.4.1
Date: Wed, 09 Oct 2024 02:37:12 +0000
Message-ID: <346906.rc1792709004@nixpkgs.nixlore.dev>
In-Reply-To: <346906.patch.51b85c5d1806@nixpkgs.nixlore.dev>
References: <346906@nixpkgs.nixlore.dev> <346906.patch.51b85c5d1806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346906#discussion_r1792709004
X-GitHub-Login: Atemu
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

Nit: This strikes me as odd: Why do you flatten a list that only contains a function? This is a no-op.
