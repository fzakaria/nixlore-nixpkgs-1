From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify cannot add source for local files
Date: Sat, 22 Jun 2024 23:52:37 +0000
Message-ID: <321857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321857
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When adding a local directory to spotify client, it always fails due to missing gsettings schema(s) and spotify crashes.
This issue is the same as the one from 2021 https://github.com/NixOS/nixpkgs/issues/120070.
Works as expected on arch based distros indicating that this an issue with nixpkgs

### Steps To Reproduce
Steps to reproduce the behavior:
1. run spotify
2. open Settings
3. turn on Show Local Files
4. click ADD A SOURCE button

### Expected behavior
Open a file chooser to select which directory to be added.

### Additional context
```
/home/leon/.nix-profile/bin/spotify: /nix/store/pqlfvq6nm4vq3cpd0f3wdl43wdvj958f-curl-8.8.0/lib/libcurl-gnutls.so.4: no version information available (required by /home/leon/.nix-profile/bin/spotify)
/nix/store/902fsnn62xgj3ljh092i9f9zb7k3j5jv-spicetify-Dribbblish/share/spotify/.spotify-wrapped: /nix/store/pqlfvq6nm4vq3cpd0f3wdl43wdvj958f-curl-8.8.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/902fsnn62xgj3ljh092i9f9zb7k3j5jv-spicetify-Dribbblish/share/spotify/.spotify-wrapped)
/nix/store/902fsnn62xgj3ljh092i9f9zb7k3j5jv-spicetify-Dribbblish/share/spotify/.spotify-wrapped: /nix/store/pqlfvq6nm4vq3cpd0f3wdl43wdvj958f-curl-8.8.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/902fsnn62xgj3ljh092i9f9zb7k3j5jv-spicetify-Dribbblish/share/spotify/.spotify-wrapped)

(spotify:132796): Gtk-WARNING **: 01:33:24.189: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.

(spotify:132796): GLib-GIO-CRITICAL **: 01:33:24.223: g_settings_schema_source_lookup: assertion 'source != NULL' failed
/proc/self/exe: /nix/store/pqlfvq6nm4vq3cpd0f3wdl43wdvj958f-curl-8.8.0/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)

(spotify:132796): GLib-GIO-ERROR **: 01:33:54.117: No GSettings schemas are installed on the system
[1]    132796 trace trap (core dumped)  spotify
```
### Notify maintainers
@eelco @ftrvxmtrx @sheenobu @mudri @timokau @Ma27 @jtojnar @freyacodes @BlankParticle @Gerg-L @mjoerg @Artturin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.5, NixOS, 24.11 (Vicuna), 24.11.20240618.c00d587`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/pfqbxdicyksnqda6h5xv285sx7vamwzd-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321857
