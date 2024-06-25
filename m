From: "kmf" <kmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: budgie-systemmonitor-applet
Date: Tue, 25 Jun 2024 12:13:01 +0000
Message-ID: <322398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322398
X-GitHub-Login: kmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Budgie Applet to show cpu frequency, ram, swap, network and uptime.

**Metadata**

* homepage URL: https://github.com/prateekmedia/budgie-systemmonitor-applet
* source URL: https://github.com/prateekmedia/budgie-systemmonitor-applet
* license: gpl3
* platforms: linux

---
**Test Code with some build issues**

```
{ lib
, stdenv
, fetchFromGitHub
, glib
, gtk3
, intltool
, libgee
, libgtop
, libpeas
, meson
, ninja
, pkg-config
, vala
, budgie
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "budgie-systemmonitor-applet";
  version = "0.2.1";

  src = fetchFromGitHub {
    owner = "prateekmedia";
    repo = "budgie-systemmonitor-applet";
    rev = "v${finalAttrs.version}";
    hash = "sha256-OWGy2LokpMOW4ZR3K+Bym7i88xQAJqWO43Pu7SjxRSw=";
  };

  nativeBuildInputs = [
    glib
    intltool
    meson
    ninja
    pkg-config
    vala
  ];

  buildInputs = [
    budgie.budgie-desktop
    gtk3
    libgee
    libpeas
    libgtop
  ];

  meta = {
    description = "Budgie Applet to show cpu frequency, ram, swap, network and uptime.";
    homepage = "https://github.com/prateekmedia/budgie-systemmonitor-applet";
    license = lib.licenses.gpl3;
    platforms = lib.platforms.linux;
    maintainers = lib.teams.budgie.members;
  };
})

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322398
