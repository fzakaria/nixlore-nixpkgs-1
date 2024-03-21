From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zookeeper: 3.7.2 -> 3.9.2
Date: Thu, 21 Mar 2024 23:39:03 +0000
Message-ID: <295992.rc1534853705@nixpkgs.nixlore.dev>
In-Reply-To: <295992.rc1534735474@nixpkgs.nixlore.dev>
References: <295992@nixpkgs.nixlore.dev> <295992.rc1534735474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295992#discussion_r1534853705
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zookeeper/default.nix b/pkgs/servers/zookeeper/default.nix
> @@ -47,8 +44,10 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://zookeeper.apache.org";
>      description = "Apache Zookeeper";
> +    changelog = "https://zookeeper.apache.org/doc/r${version}/releasenotes.html";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ nathan-gs pradeepchhetri ztzg ];
>      platforms = platforms.unix;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

Adjusted, thanks! `binaryNativeCode` does not make sense here it's all `.jar`.
