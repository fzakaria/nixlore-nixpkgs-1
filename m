From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 15 May 2025 19:53:11 +0000
Message-ID: <374302.rc2091867594@nixpkgs.nixlore.dev>
In-Reply-To: <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2091867594
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/package.nix b/pkgs/by-name/va/vala-panel-appmenu/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +    ++ lib.optional enableMate mate.mate-panel-with-applets
> +    ++ lib.optionals enableJayatana [
> +      jdk
> +      stripJavaArchivesHook
> +    ];
> +
> +  buildInputs =
> +    [

There is `appmenu-glib-translator` dependency, which should probably be unvendored (built as a separate package):

https://gitlab.com/vala-panel-project/vala-panel-appmenu/-/blob/f05d28d805a22a7564895aa178772361c44b6b7a/lib/meson.build

Though looking at the OpenMandriva package, this is the upstream:

https://github.com/OpenMandrivaAssociation/appmenu-glib-translator/blob/master/appmenu-glib-translator.spec#L15
