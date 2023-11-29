From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: hardcode gsettings schemas
Date: Wed, 29 Nov 2023 21:58:29 +0000
Message-ID: <271037.rc1409915163@nixpkgs.nixlore.dev>
In-Reply-To: <271037.patch.30c1ada151a9@nixpkgs.nixlore.dev>
References: <271037@nixpkgs.nixlore.dev> <271037.patch.30c1ada151a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271037#discussion_r1409915163
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/patches/3.0-hardcode-gsettings.patch b/pkgs/development/libraries/gtk/patches/3.0-hardcode-gsettings.patch
> @@ -0,0 +1,370 @@
> [...]
> +   GAction *action;
> + 
> +-  settings = g_settings_new ("org.gtk.Demo");
> ++  {
> ++    g_autoptr(GSettingsSchemaSource) schema_source;
> ++    g_autoptr(GSettingsSchema) schema;
> ++    schema_source = g_settings_schema_source_new_from_directory("@gtk@",
> ++                                                                g_settings_schema_source_get_default(),

Since we are calling `lookup` with `recursive=FALSE`, the `parent` argument is actually pointless and can just be `NULL`.
