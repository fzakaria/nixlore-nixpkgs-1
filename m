From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip: build package from source
Date: Tue, 09 Jan 2024 00:28:33 +0000
Message-ID: <279545.rc1445507768@nixpkgs.nixlore.dev>
In-Reply-To: <279545.rc1445127322@nixpkgs.nixlore.dev>
References: <279545@nixpkgs.nixlore.dev> <279545.rc1445127322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279545#discussion_r1445507768
X-GitHub-Login: nbdd0121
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

! I didn't realize that. I followed the same pattern as some other electron packages (if you grep for `locales,resources` you get 17 matches). Does this mean that just copying the app.asar file would be enough? Is app.asar.unpacked necessary?
