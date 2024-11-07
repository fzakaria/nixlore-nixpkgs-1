From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Thu, 07 Nov 2024 12:37:58 +0000
Message-ID: <354161.rc1832612406@nixpkgs.nixlore.dev>
In-Reply-To: <354161.patch.4d98fc18e856@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.patch.4d98fc18e856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r1832612406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
> @@ -90,34 +62,65 @@ stdenv.mkDerivation rec {
> [...]
> -    runHook postUnpack
> -  '';
> +    # Delete unecessary libraries - these are provided by nixos.
> +    pushd TeamSpeak3-Client-linux_amd64/
>  
> -  buildPhase = ''
> -    runHook preBuild
> +    # I hate `find`.

```suggestion
    # Delete unecessary libraries - these are provided by nixos
```
me, too
