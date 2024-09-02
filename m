From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signalbackup-tools: 20240816 -> 20240830
Date: Mon, 02 Sep 2024 23:43:26 +0000
Message-ID: <338253.rc1741292286@nixpkgs.nixlore.dev>
In-Reply-To: <338253@nixpkgs.nixlore.dev>
References: <338253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338253#discussion_r1741292286
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12502,7 +12502,9 @@ with pkgs;
>    sigil = libsForQt5.callPackage ../applications/editors/sigil { };
>  
>    signalbackup-tools = darwin.apple_sdk_11_0.callPackage
> -    ../applications/networking/instant-messengers/signalbackup-tools { };
> +    ../applications/networking/instant-messengers/signalbackup-tools {
> +      inherit (darwin.apple_sdk.frameworks) Security;

Please use `darwin.apple_sdk.frameworks.Security` directly, see https://github.com/NixOS/nixpkgs/issues/204303
