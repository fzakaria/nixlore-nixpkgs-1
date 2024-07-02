From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Tue, 02 Jul 2024 22:37:37 +0000
Message-ID: <324155.rc1663239711@nixpkgs.nixlore.dev>
In-Reply-To: <324155.patch.3cb23cec239d@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev> <324155.patch.3cb23cec239d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#discussion_r1663239711
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix
> @@ -150,7 +154,9 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) (
>      mv $out/Library/Frameworks/IOKit.framework $out/Library/PrivateFrameworks
>    '';
>  
> -  appleHeaders = builtins.readFile (./. + "/headers-${arch}.txt");
> +  appleHeaders = let
> +    name = if stdenv.hostPlatform.darwinSdkVersion == "10.12" then "headers-10.12-${arch}.txt" else "headers-${arch}.txt";

Couldn’t this just be `headers-10.12.txt` and `headers-11.0.txt`?
