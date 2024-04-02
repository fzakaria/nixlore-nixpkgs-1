From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: move LICENSE.txt
Date: Tue, 02 Apr 2024 20:31:50 +0000
Message-ID: <300901.rc1548570133@nixpkgs.nixlore.dev>
In-Reply-To: <300901.patch.b64bb8112960@nixpkgs.nixlore.dev>
References: <300901@nixpkgs.nixlore.dev> <300901.patch.b64bb8112960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300901#discussion_r1548570133
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
> @@ -166,6 +166,12 @@ stdenv.mkDerivation rec {
>      )
>    '';
>  
> +  # needed to prevent collisions between the LICENSE.txt files of
> +  # bambu-studio and orca-sliver.
> +  postInstall = ''
> +    mv $out/LICENSE.txt $out/LICENSE-${finalAttrs.pname}.txt

i think this is ok, an other candidate location could be `$out/share/doc/` and there is also `$out/README.md` that may deserve similar treatment

I'll leave it upto you, unless others have suggestions
