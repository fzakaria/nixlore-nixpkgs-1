From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] power-profiles-daemon: 0.20 -> 0.21
Date: Mon, 08 Apr 2024 08:14:58 +0000
Message-ID: <301466.c2042132552@nixpkgs.nixlore.dev>
In-Reply-To: <301466@nixpkgs.nixlore.dev>
References: <301466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301466#issuecomment-2042132552
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works without it:

- If no backend driver support it, it won't even try to connect to the upower dbus interface.
- If the backend driver supports it but ppd can't find the upower dbus interface, ppd continues without upower support.

[Edit]: adding reference for claims:

1. https://gitlab.freedesktop.org/upower/power-profiles-daemon/-/blob/main/src/power-profiles-daemon.c?ref_type=heads#L1440
2. https://gitlab.freedesktop.org/upower/power-profiles-daemon/-/blob/main/src/power-profiles-daemon.c?ref_type=heads#L1149
