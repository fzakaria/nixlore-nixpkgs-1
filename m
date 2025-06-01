From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sun, 01 Jun 2025 00:07:42 +0000
Message-ID: <379731.rc2118436325@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2118247417@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2118247417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2118436325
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

> Unless we want to alias `ssh.startAgent` to `services.gnome.gcr-ssh-agent.enable`

I was more thinking about a deprecation in the package, not the module options.

---

I don't have a strong opinion on whether it's needed, I'm just throwing the question out there for someone more familiar to ponder :grin: 

Do you think people are relying on this package having `ssh-agent` support without using it via the nixos modules that are doing the migration?
