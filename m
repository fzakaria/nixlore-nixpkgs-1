From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 0.47.0 -> 0.48.0
Date: Fri, 18 Apr 2025 20:56:08 +0000
Message-ID: <399817.rc2051112979@nixpkgs.nixlore.dev>
In-Reply-To: <399817.rc2051012719@nixpkgs.nixlore.dev>
References: <399817@nixpkgs.nixlore.dev> <399817.rc2051012719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399817#discussion_r2051112979
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -70,7 +69,7 @@ let
>    });
>  
>  in
> -stdenvNoCC.mkDerivation rec {

I'm not sure how rec helps with that, can you give me an example to illustrate? Most uses of rec I see is to be able to refer to values inside the attrset, but we're not doing that here, which made me think the rec was useless (and afaik it slows down evaluation). In fact, I also don't understand how finalAttrs has any impact on on frontend derivation either given it never refers to it.
