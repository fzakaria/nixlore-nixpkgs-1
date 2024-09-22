From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-cli: init at 0.2.2
Date: Sun, 22 Sep 2024 22:24:02 +0000
Message-ID: <343618.rc1770647583@nixpkgs.nixlore.dev>
In-Reply-To: <343618@nixpkgs.nixlore.dev>
References: <343618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343618#discussion_r1770647583
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-cli/fix-env-sh.nix b/pkgs/by-name/en/ente-cli/fix-env-sh.nix
> @@ -0,0 +1,16 @@
> +{ lib, dbus }:
> +
> +''
> +  # adding dbus to path fixes:
> +  #> ente-cli-test> error getting password from keyring: exec: "dbus-launch": executable file not found in $PATH
> +  export PATH="$PATH:${lib.makeBinPath [ dbus ]}"

Why not put `dbus` in `nativeBuildInputs`?
