From: "meanwhile131" <meanwhile131@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxedid: init at 0.0.33
Date: Tue, 29 Oct 2024 06:29:11 +0000
Message-ID: <345711.c2443320568@nixpkgs.nixlore.dev>
In-Reply-To: <345711@nixpkgs.nixlore.dev>
References: <345711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345711#issuecomment-2443320568
X-GitHub-Login: meanwhile131
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When packaging wxEDID I tried using wrapGAppsHook3, but it segfaults if i launch wxedid and not .wxedid-wrapped:
```
zsh: segmentation fault (core dumped)  wxedid
```
Also, with wrapGAppsHook3 it crashes when trying to use the open dialog:
```
(.wxedid-wrapped:50963): GLib-GIO-ERROR **: 10:25:48.076: No GSettings schemas are installed on the system
zsh: trace trap (core dumped)  .wxedid-wrapped
```
When using makeWrapper and explicitly adding GSETTINGS_SCHEMA_DIR it seems to work:
```
preFixup = ''
  wrapProgram $out/bin/wxedid --prefix GSETTINGS_SCHEMA_DIR : "${gtk3}/share/gsettings-schemas/${gtk3.name}/glib-2.0/schemas"
'';
```
