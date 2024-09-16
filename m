From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitstatus: add prompt scripts and share helper
Date: Mon, 16 Sep 2024 12:20:27 +0000
Message-ID: <342032.rc1761042642@nixpkgs.nixlore.dev>
In-Reply-To: <342032.patch.003a8a41e33f@nixpkgs.nixlore.dev>
References: <342032@nixpkgs.nixlore.dev> <342032.patch.003a8a41e33f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342032#discussion_r1761042642
X-GitHub-Login: SuperSandro2000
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

```suggestion
    cat <<EOF > $out/bin/gitstatus-share
    #!${runtimeShell}
    # Run this script to find the gitstatus shared folder where all the shell
    # integration scripts are living.
    echo $out/share/gitstatus
    EOF
```
