From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Thu, 07 Nov 2024 12:29:38 +0000
Message-ID: <354161.rc1832601405@nixpkgs.nixlore.dev>
In-Reply-To: <354161.rc1832471608@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.rc1832471608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r1832601405
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
> @@ -141,14 +142,16 @@ stdenv.mkDerivation rec {
> [...]
>        ln -s $out/lib/teamspeak/ts3client $out/bin/ts3client
>  
> +      runHook postInstall
> +    '';
> +
> +  preFixup =
> +    ''
>        wrapProgram $out/bin/ts3client \

I solved that particular problem in a later commit. One step at a time.
