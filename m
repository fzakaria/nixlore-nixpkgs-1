From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/akkoma: remove IFD
Date: Tue, 18 Feb 2025 12:31:32 +0000
Message-ID: <382944.rc1959659004@nixpkgs.nixlore.dev>
In-Reply-To: <382944.rc1959431845@nixpkgs.nixlore.dev>
References: <382944@nixpkgs.nixlore.dev> <382944.rc1959431845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382944#discussion_r1959659004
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

Looking at the docs, https://www.erlang.org/doc/apps/kernel/inet.html, for ipv4 it doesn't look too bad on the otherhand ivp6 does not look too fun.
