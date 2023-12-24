From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: init at 0-unstable-2024-01-17
Date: Sun, 24 Dec 2023 06:35:23 +0000
Message-ID: <266339.r1795526230@nixpkgs.nixlore.dev>
In-Reply-To: <266339@nixpkgs.nixlore.dev>
References: <266339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266339#pullrequestreview-1795526230
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This needs an extra
```nix
  postInstall = ''
    substituteInPlace $out/share/wayland-sessions/cosmic.desktop --replace '/usr/bin/start-cosmic' "$out/bin/start-cosmic"
  '';
```
to replace the hardcoded path in share/wayland-sessions/cosmic.desktop.
