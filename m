From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Fri, 30 May 2025 22:06:22 +0000
Message-ID: <379731.rc2116720378@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2116707143@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2116707143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2116720378
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcr/4.nix b/pkgs/development/libraries/gcr/4.nix
> @@ -80,11 +80,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          ssh-add = '${lib.getExe' openssh "ssh-add"}'
> +          ssh-agent = '${lib.getExe' openssh "ssh-agent"}'
> +        ''
> +        + lib.optionalString systemdSupport ''
> +          systemctl = '${lib.getExe' systemd "systemctl"}'
> +        ''
> +      )
> +    }"

That's actually a better idea, there's no reason why we wouldn't here.
