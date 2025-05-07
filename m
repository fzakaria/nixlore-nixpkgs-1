From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autopsy: fix java.lang.UnsatisfiedLinkError
Date: Wed, 07 May 2025 15:43:58 +0000
Message-ID: <404797.rc2077952689@nixpkgs.nixlore.dev>
In-Reply-To: <404797.patch.b58041abb1aa@nixpkgs.nixlore.dev>
References: <404797@nixpkgs.nixlore.dev> <404797.patch.b58041abb1aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404797#discussion_r2077952689
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autopsy/package.nix b/pkgs/by-name/au/autopsy/package.nix
> @@ -44,9 +45,11 @@ stdenv.mkDerivation rec {
>      # Run the provided setup script to make files executable and copy sleuthkit
>      TSK_JAVA_LIB_PATH="${sleuthkit}/share/java" bash $out/unix_setup.sh -j '${jdkWithJfx}' -n autopsy
>  
> +    # --add-flags "--nosplash" -> https://github.com/sleuthkit/autopsy/issues/6980
>      substituteInPlace $out/bin/autopsy \
>        --replace-warn 'APPNAME=`basename "$PRG"`' 'APPNAME=autopsy'
>      wrapProgram $out/bin/autopsy \
> +      --add-flags "--nosplash" \

I'm thinking, this modification could be added in the commit message to be complete.

Also, if you could remove the comment in line 48 : 
```
# --add-flags "--nosplash" -> https://github.com/sleuthkit/autopsy/issues/6980
```
And just add a comment before the `wrapProgram` with just the link issue of autopsy about the `nosplash` issue.
