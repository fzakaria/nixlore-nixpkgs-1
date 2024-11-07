From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Thu, 07 Nov 2024 10:53:32 +0000
Message-ID: <354161.rc1832471608@nixpkgs.nixlore.dev>
In-Reply-To: <354161.patch.4d98fc18e856@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.patch.4d98fc18e856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r1832471608
X-GitHub-Login: SuperSandro2000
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

Are we doing now double wrapping here?
