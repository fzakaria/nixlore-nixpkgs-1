From: "8Vinso8" <8Vinso8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strawberry: crash when selecting a file
Date: Sun, 22 Feb 2026 22:26:11 +0000
Message-ID: <423623.c3941823261@nixpkgs.nixlore.dev>
In-Reply-To: <423623@nixpkgs.nixlore.dev>
References: <423623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423623#issuecomment-3941823261
X-GitHub-Login: 8Vinso8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this to config + adding gsettings-desktop-schemas to system packages seems to fix the issue:
`
environment.sessionVariables.XDG_DATA_DIRS = [
    "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}"
    "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
  ];
`
