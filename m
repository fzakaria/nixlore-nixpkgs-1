From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mate.libmateweather: build against libsoup_3
Date: Fri, 18 Apr 2025 10:34:40 +0000
Message-ID: <398828.c2815213712@nixpkgs.nixlore.dev>
In-Reply-To: <398828@nixpkgs.nixlore.dev>
References: <398828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398828#issuecomment-2815213712
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that will likely be a separate issue and a quick guess is we probably need https://github.com/GNOME/libxml2/commit/ee1a43d4a5eb47c0b88d7d8e9b19ba82d9730ef5 for [DTD content](https://github.com/mate-desktop/libmateweather/blob/master/data/locations.dtd), ~~if you are around you can try if `system.replaceDependencies.replacements` with https://github.com/NixOS/nixpkgs/pull/399595 helps (or I guess I will try that this weekend).~~ Actually the DTD contents are used to generated the Location files, so they are used in build time and not runtime.
