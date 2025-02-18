From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/akkoma: remove IFD
Date: Tue, 18 Feb 2025 13:32:48 +0000
Message-ID: <382944.rc1959756717@nixpkgs.nixlore.dev>
In-Reply-To: <382944.rc1959431845@nixpkgs.nixlore.dev>
References: <382944@nixpkgs.nixlore.dev> <382944.rc1959431845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382944#discussion_r1959756717
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -149,7 +148,7 @@ let
>            if isAbsolutePath addr
>              then mkTuple
>                [ (mkAtom ":local") addr ]
> -            else mkRaw (erlAddr addr);
> +            else mkRaw (fileContents (erlAddr addr));

I managed to write a IP parser but it only matches the ipAddress option's regex.
