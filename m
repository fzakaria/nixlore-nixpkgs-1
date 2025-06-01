From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sun, 01 Jun 2025 20:10:43 +0000
Message-ID: <379731.rc2119535024@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2118247417@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2118247417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2119535024
X-GitHub-Login: nezia1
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

> I don’t think it is necessary. The ssh agent in GCR is equivalent, and there is no good way to provide it in both without it conflicting.
> 
> As long as the change is documented in release notes and perhaps posted in https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574, we should be fine.

So should we just default the `startAgent` value to `gcr-ssh-agent.enable`'s value, or the opposite, or perhaps remove one of them? Let me know what you think the best course of action is.
