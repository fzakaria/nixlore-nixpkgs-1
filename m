From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.*: Don't remove shell scripts, they are invoked by JetBrains Gateway
Date: Sat, 31 May 2025 12:07:40 +0000
Message-ID: <409655.rc2117763603@nixpkgs.nixlore.dev>
In-Reply-To: <409655.patch.6aedf3f62bbd@nixpkgs.nixlore.dev>
References: <409655@nixpkgs.nixlore.dev> <409655.patch.6aedf3f62bbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409655#discussion_r2117763603
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/bin/linux.nix b/pkgs/applications/editors/jetbrains/bin/linux.nix
> @@ -119,7 +119,7 @@ lib.makeOverridable mkDerivation (
>  
>        launcher="$out/$pname/bin/${loName}"
>        if [ -e "$launcher" ]; then
> -        rm "$launcher".sh # We do not wrap the old script-style launcher anymore.
> +        echo 'Normal launcher exists'

The scripts need to be wrapped if they are to remain.
