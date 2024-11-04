From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: allow not setting bindaddress
Date: Mon, 04 Nov 2024 18:58:47 +0000
Message-ID: <353681.rc1828235750@nixpkgs.nixlore.dev>
In-Reply-To: <353681.patch.abeafd2a72c3@nixpkgs.nixlore.dev>
References: <353681@nixpkgs.nixlore.dev> <353681.patch.abeafd2a72c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353681#discussion_r1828235750
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -198,13 +198,16 @@ let
>    '';
>  
>    serverPort =
> +    let
> +      address = cfg.serverSettings.bindaddress or "";

This should explicitly check for `null`
