From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.*: Don't remove shell scripts, they are invoked by JetBrains Gateway
Date: Fri, 23 May 2025 20:17:13 +0000
Message-ID: <409655.rc2105360593@nixpkgs.nixlore.dev>
In-Reply-To: <409655.patch.6aedf3f62bbd@nixpkgs.nixlore.dev>
References: <409655@nixpkgs.nixlore.dev> <409655.patch.6aedf3f62bbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409655#discussion_r2105360593
X-GitHub-Login: JohnRTitor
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

Perhaps just remove this if clause altogether, invert the condition and place the content of else clause there. 

Also, we need to wrap the .sh launcher too if we want it to work properly.
