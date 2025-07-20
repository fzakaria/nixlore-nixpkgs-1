From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restrict-suid-sgid: init
Date: Sun, 20 Jul 2025 10:47:48 +0000
Message-ID: <415579.c3094436372@nixpkgs.nixlore.dev>
In-Reply-To: <415579@nixpkgs.nixlore.dev>
References: <415579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415579#issuecomment-3094436372
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `DefaultRestrictSUIDSGID` coming to systemd 258 (https://github.com/systemd/systemd/pull/38126), this is no longer required.

Instead, it is trivially possible to set `systemd.settings.DefaultRestrictSUIDSGID = true;` once the rfc 42 conversion (https://github.com/NixOS/nixpkgs/pull/426692) is merged, or setting `systemd.extraConfig = "DefaultRestrictSUIDSGID=yes";` before then.

To ensure things don't gloriously break, one needs to set `RestrictSUIDSGID = false;` for services that need to create suid/sgid files, done in https://github.com/NixOS/nixpkgs/pull/426882
