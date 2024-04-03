From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: move LICENSE.txt
Date: Wed, 03 Apr 2024 08:57:29 +0000
Message-ID: <300901.rc1549286083@nixpkgs.nixlore.dev>
In-Reply-To: <300901.patch.b64bb8112960@nixpkgs.nixlore.dev>
References: <300901@nixpkgs.nixlore.dev> <300901.patch.b64bb8112960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300901#discussion_r1549286083
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
> @@ -166,6 +166,16 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  # needed to prevent collisions between the LICENSE.txt files of
> +  # bambu-studio and orca-sliver.
> +  postInstall = ''
> +    mkdir -p $out/share/doc
> +    mv $out/LICENSE.txt $out/share/doc/LICENSE.txt
> +    if [ -f $out/README.md ]; then

is there a situation when README.md not there ?

i only looked at babmu-studio
