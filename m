From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] LXQt: update to version 2.0.0
Date: Fri, 19 Apr 2024 01:59:00 +0000
Message-ID: <305107.c2065612667@nixpkgs.nixlore.dev>
In-Reply-To: <305107@nixpkgs.nixlore.dev>
References: <305107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305107#issuecomment-2065612667
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my side, which is GNOME Wayland,

- On master:
  ```bash
  $ lxqt-archiver # runs via xwayland
  $ QT_QPA_PLATFORM=wayland lxqt-archiver # runs via wayland
  ```
- On master, with this PR applied:
  ```bash
  $ lxqt-archiver # runs via xwayland
  # qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
  $ QT_QPA_PLATFORM=wayland lxqt-archiver # doesn't run (regression!)
  ```
- On master, with this PR applied and `qtwayland` added:
  ```bash
  $ lxqt-archiver # runs via wayland
  $ QT_QPA_PLATFORM=wayland lxqt-archiver # runs via wayland
  ```
