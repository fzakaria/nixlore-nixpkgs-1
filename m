From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis: init at 5.0.9
Date: Thu, 21 Nov 2024 09:20:22 +0000
Message-ID: <340706.rc1851654973@nixpkgs.nixlore.dev>
In-Reply-To: <340706.rc1851465624@nixpkgs.nixlore.dev>
References: <340706@nixpkgs.nixlore.dev> <340706.rc1851465624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340706#discussion_r1851654973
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

Well, it's directly used by the code [here](https://github.com/NixOS/nixpkgs/blob/cc960b6eeeaf40964ec547ff849293a74cd4f367/pkgs/by-name/oc/ocis/package.nix#L59). Plus, it's a separate frontend that could theoretically be hosted independently, so I don't think keeping `passthru.web` does any harm..?
