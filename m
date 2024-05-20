From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.nautilus: leaks build date into metainfo
Date: Mon, 20 May 2024 17:53:10 +0000
Message-ID: <313164.c2120925570@nixpkgs.nixlore.dev>
In-Reply-To: <313164@nixpkgs.nixlore.dev>
References: <313164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313164#issuecomment-2120925570
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would argue that the dynamic releases as introduced in https://gitlab.gnome.org/GNOME/nautilus/-/commit/5a4fc5664e05f7633894ebb564a7e0b0e73c2e0f should not be used in stable releases in the first place. Instead the stable versions should be added as suggested by the comment in https://gitlab.gnome.org/GNOME/nautilus/-/commit/979891166ad36e3352322e22f23b3cd20b0a7ff. Ideally with release notes ([example](https://gitlab.gnome.org/GNOME/file-roller/-/blob/c9188e4cadecbb90010649162321910ef2a4bf44/data/org.gnome.FileRoller.appdata.xml.in#L39)) so that libadwaita can [display what’s new in the about dialogue](https://gnome.pages.gitlab.gnome.org/libadwaita/doc/main/ctor.AboutWindow.new_from_appdata.html). (And [generate](https://gitlab.gnome.org/GNOME/buoh/-/blob/ac3dd21f46e90d08a959bfa5d42a913f01cd6462/meson.build#L65-71) the NEWS file from the XML then.)

And for snapshots, it should use the commit date, not the current or fake one. That can be easily, if uglily obtained in Meson:

```meson
vcs_tag(
  command: ['git', 'show', '-s', '--format=%cs'],
  input: configure_file(
    input: files('org.gnome.Nautilus.appdata.xml.in.in.in'),
    output: 'org.gnome.Nautilus.appdata.xml.in.in',
    configuration: appdata_conf
  ),
  output:'gnome.Nautilus.appdata.xml.in',
  replace_string:'@BUILD_DATE@',
)
```

By the way, looks like GTK [dropped the date altogether](https://gitlab.gnome.org/GNOME/gtk/-/commit/d6f4a0d2cfe3e3c605d09349a2fb1c8dda99e956) but that probably makes it invalid AppStream file.
