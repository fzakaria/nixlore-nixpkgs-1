From: "chetgurevitch" <chetgurevitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitstatus: add prompt scripts and share helper
Date: Tue, 17 Sep 2024 17:48:37 +0000
Message-ID: <342032.rc1763648449@nixpkgs.nixlore.dev>
In-Reply-To: <342032.rc1761042642@nixpkgs.nixlore.dev>
References: <342032@nixpkgs.nixlore.dev> <342032.rc1761042642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342032#discussion_r1763648449
X-GitHub-Login: chetgurevitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitstatus/default.nix b/pkgs/applications/version-management/gitstatus/default.nix
> @@ -23,13 +30,23 @@ stdenv.mkDerivation rec {
> [...]
>        --replace "_gitstatus_install_main ." "_gitstatus_install_main $out"
> +
> +    cat <<SCRIPT > $out/bin/gitstatus-share
> +    #!${runtimeShell}
> +    # Run this script to find the gitstatus shared folder where all the shell
> +    # integration scripts are living.
> +    echo $out/share/gitstatus
> +    SCRIPT

Changed SCRIPT to EOF
