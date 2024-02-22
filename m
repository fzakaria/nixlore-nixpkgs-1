From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: 0.9.0 -> 0.10.0
Date: Thu, 22 Feb 2024 16:27:46 +0000
Message-ID: <290627.c1959811868@nixpkgs.nixlore.dev>
In-Reply-To: <290627@nixpkgs.nixlore.dev>
References: <290627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290627#issuecomment-1959811868
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto Version 0.10.0 introduced these three new dependencies: gvfs, granite, sassc (see https://github.com/ErikReider/SwayNotificationCenter/releases/tag/v0.10.0).
According to https://github.com/ErikReider/SwayNotificationCenter/blob/main/build-scripts/PKGBUILD gvfs and granite are runtime dependencies and sassc is a buildtime dependency (if I understand it correctly).
So gvfs and granite should be added to the `buildInputs` while sassc should be added to `nativeBuildInputs` right?
Also https://github.com/NixOS/nixpkgs/commit/b86adcb62880609cf06e14aa210460943eb34e9c introduced the line `substituteInPlace src/functions.vala --replace /usr/local/etc $out/etc` in `postPatch` which is also not needed anymore. Tell me if I'm wrong :grin:
