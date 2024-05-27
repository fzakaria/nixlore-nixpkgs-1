From: "Herschenglime" <Herschenglime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_gnome.pomodoro_0.24.1_=E2=86=92_0.25.1?=
Date: Mon, 27 May 2024 03:57:14 +0000
Message-ID: <314999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314999
X-GitHub-Login: Herschenglime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: gnome-pomodoro
- Latest released version: 0.25.1

- Current version on the unstable channel: 0.24.1
- Current version on the stable/release channel: 0.24.1

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@jtojnar - I saw that you merged the last update from a bot

The current version's main app still works but the extension component is broken on gnome 46.1.

I tried simply doing the version bump with the following overlay:
```nix
    # see "Overriding a package inside a scope" in overlay wiki page
    # gnome scope overrides:
    gnome = prev.gnome.overrideScope' (gfinal: gprev: {
      # update gnome pomodoro to work on 46
      pomodoro = let
      in gprev.pomodoro.overrideAttrs (oldAttrs: rec {
        pname = "gnome-pomodoro";
        version = "0.25.1";
        src = prev.fetchFromGitHub {
          owner = pname;
          repo = pname;
          rev = version;
          hash = "sha256-tvNZqOw0XQF+3tD5b44LimPMHkmbYTu5wTtQfLHCgzo=";
        };
      });
    });
```
But the build fails because its unable to patch meson-post-install.sh:
```
gnome-pomodoro> building '/nix/store/x0ppil5xd59w81yzw98j7z3skbrxz6w5-gnome-pomodoro-0.25.1.drv'
gnome-pomodoro> Running phase: unpackPhase
gnome-pomodoro> unpacking source archive /nix/store/zhf40gsili4mg3scfhkh6740y2n0ia8g-source
gnome-pomodoro> source root is source
gnome-pomodoro> Running phase: patchPhase
gnome-pomodoro> applying patch /nix/store/s716ayi7iprbi9f3jn8g24ybwq65y5mq-fix-schema-path.patch
gnome-pomodoro> patching file data/meson.build
gnome-pomodoro> Hunk #1 succeeded at 52 (offset 21 lines).
gnome-pomodoro> can't find file to patch at input line 18
gnome-pomodoro> Perhaps you used the wrong -p or --strip option?
gnome-pomodoro> The text leading up to this was:
gnome-pomodoro> --------------------------
gnome-pomodoro> |diff --git a/meson-post-install.sh b/meson-post-install.sh
gnome-pomodoro> |index bf4013a..c87fba4 100644
gnome-pomodoro> |--- a/meson-post-install.sh
gnome-pomodoro> |+++ b/meson-post-install.sh
gnome-pomodoro> --------------------------
gnome-pomodoro> File to patch: 
gnome-pomodoro> Skip this patch? [y] 
gnome-pomodoro> Skipping patch.
gnome-pomodoro> 1 out of 1 hunk ignored
gnome-pomodoro> patching file meson.build
gnome-pomodoro> Hunk #1 succeeded at 42 (offset 2 lines).
error: builder for '/nix/store/x0ppil5xd59w81yzw98j7z3skbrxz6w5-gnome-pomodoro-0.25.1.drv' failed with exit code 1;
```
I'm not sure if there's something wrong with my overlay or something that needs to be changed about the patch script. Would this happen if something changed upstream?

Thanks!

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314999
