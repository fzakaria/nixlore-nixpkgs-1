From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: fix bashreadline
Date: Sun, 21 Jul 2024 21:29:21 +0000
Message-ID: <328899.rc1685815175@nixpkgs.nixlore.dev>
In-Reply-To: <328899.rc1685802190@nixpkgs.nixlore.dev>
References: <328899@nixpkgs.nixlore.dev> <328899.rc1685802190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328899#discussion_r1685815175
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcc/package.nix b/pkgs/by-name/bc/bcc/package.nix
> @@ -33,15 +35,25 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>  
>    patches = [
>      # This is needed until we fix
>      # https://github.com/NixOS/nixpkgs/issues/40427
>      ./fix-deadlock-detector-import.patch
> +    # Quick & dirty fix for bashreadline
> +    # https://github.com/NixOS/nixpkgs/issues/328743
> +    ./bashreadline.py-remove-dependency-on-elftools.patch

Thanks, I couldn't understand the pkgs/by-name check failure without any message attached to it as I was sure I had added the file... (the git add is right here in my shell history, now curious how that went wrong...)

Anyway, fixed. Thanks!
