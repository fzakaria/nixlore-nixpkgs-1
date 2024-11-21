From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis: init at 5.0.9
Date: Thu, 21 Nov 2024 07:27:48 +0000
Message-ID: <340706.rc1851496382@nixpkgs.nixlore.dev>
In-Reply-To: <340706.rc1851465624@nixpkgs.nixlore.dev>
References: <340706@nixpkgs.nixlore.dev> <340706.rc1851465624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340706#discussion_r1851496382
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocis/package.nix b/pkgs/by-name/oc/ocis/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/bin/
> +    cp ocis/bin/ocis $out/bin/
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    web = callPackage ./web.nix { };

@FliegendeWurst Sorry but I'm not familiar with this usage. I encountered infinite recursion with this suggested change applied. Should I make other changes in order to make this work?
