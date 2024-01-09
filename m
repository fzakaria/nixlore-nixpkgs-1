From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip: build package from source
Date: Tue, 09 Jan 2024 08:01:32 +0000
Message-ID: <279545.rc1445743043@nixpkgs.nixlore.dev>
In-Reply-To: <279545.rc1445127322@nixpkgs.nixlore.dev>
References: <279545@nixpkgs.nixlore.dev> <279545.rc1445127322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279545#discussion_r1445743043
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

In general, both `app.asar` and `app.asar.unpacked` are necessary (when they exist). For the specific case of Zulip, at this time, `app.asar.unpacked` only has the `fs-xattr` module which is only loaded on macOS. But we probably want to keep the whole `resources` directory to avoid surprises in the future.
