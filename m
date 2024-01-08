From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip: build package from source
Date: Mon, 08 Jan 2024 18:36:34 +0000
Message-ID: <279545.rc1445127322@nixpkgs.nixlore.dev>
In-Reply-To: <279545.r1809769016@nixpkgs.nixlore.dev>
References: <279545@nixpkgs.nixlore.dev> <279545.r1809769016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279545#discussion_r1445127322
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zulip/default.nix b/pkgs/applications/networking/instant-messengers/zulip/default.nix
> @@ -1,36 +1,70 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/share/lib/zulip"
> +    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/zulip"

You haven’t provided any way for Zulip to find `locales` and `resources.pak` at that path. It doesn’t need them though—those are from Electron and already used from `${electron.unwrapped}/libexec/electron`.
