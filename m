From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sun, 01 Jun 2025 10:14:01 +0000
Message-ID: <379731.rc2118989750@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2118247417@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2118247417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2118989750
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-keyring/package.nix b/pkgs/by-name/gn/gnome-keyring/package.nix
> @@ -71,16 +67,8 @@ stdenv.mkDerivation rec {
>      # installation directories
>      "-Dpkcs11-config=${placeholder "out"}/etc/pkcs11" # todo: this should probably be /share/p11-kit/modules
>      "-Dpkcs11-modules=${placeholder "out"}/lib/pkcs11"
> -    # gnome-keyring doesn't build with ssh-agent by default anymore, we need to
> -    # switch to using gcr https://github.com/NixOS/nixpkgs/issues/140824
> -    "-Dssh-agent=true"

> there is no good way to provide it in both without it conflicting.

SGTM 

> As long as the change is documented in release notes and perhaps posted in https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574, we should be fine.

So we just need an additional release note, this time in the "backwards incompatibilities" section of `doc/manual/release-notes/rl-2511.section.md1
` instead of `nixos/doc/manual/release-notes/rl-2511.section.md`.

Something along the lines of:

> `pkgs.gnome-keyring` no longer enables ssh-agent by default because it has been deprecated upstream. You should use `pkgs.gcr_4` instead, which provides the same features.
