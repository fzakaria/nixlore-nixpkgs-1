From: "coastalwhite" <coastalwhite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.connectorx: init at 0.4.1
Date: Sun, 12 Jan 2025 16:44:11 +0000
Message-ID: <312884.rc1912489924@nixpkgs.nixlore.dev>
In-Reply-To: <312884.rc1896872264@nixpkgs.nixlore.dev>
References: <312884@nixpkgs.nixlore.dev> <312884.rc1896872264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312884#discussion_r1912489924
X-GitHub-Login: coastalwhite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2065,6 +2065,10 @@ self: super: with self; {
>  
>    connection-pool = callPackage ../development/python-modules/connection-pool { };
>  
> +  connectorx = callPackage ../development/python-modules/connectorx {
> +    krb5-c = pkgs.krb5;

This is because it will otherwise try to use `python3Packages.krb5`. This is following the comment from above <https://github.com/NixOS/nixpkgs/pull/312884#discussion_r1727169522>.
