From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: hardcode gsettings schemas
Date: Wed, 29 Nov 2023 22:04:33 +0000
Message-ID: <271037.rc1409920197@nixpkgs.nixlore.dev>
In-Reply-To: <271037.patch.30c1ada151a9@nixpkgs.nixlore.dev>
References: <271037@nixpkgs.nixlore.dev> <271037.patch.30c1ada151a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271037#discussion_r1409920197
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/patches/3.0-hardcode-gsettings.patch b/pkgs/development/libraries/gtk/patches/3.0-hardcode-gsettings.patch
> @@ -0,0 +1,370 @@
> [...]
> +-  settings = g_settings_new ("org.gtk.Demo");
> ++  {
> ++    g_autoptr(GSettingsSchemaSource) schema_source;
> ++    g_autoptr(GSettingsSchema) schema;
> ++    schema_source = g_settings_schema_source_new_from_directory("@gtk@",
> ++                                                                g_settings_schema_source_get_default(),
> ++                                                                TRUE, NULL);
> ++    schema = g_settings_schema_source_lookup(schema_source, "org.gtk.Demo",

The default schema source is what implements overriding schema with environment variables so when we do not use it, the `extraGSettingsOverrides` NixOS option will be without effect.

We should probably tweak the patch to check the default schema first and only look in the hardcoded one when the schema is missing in the default one.
