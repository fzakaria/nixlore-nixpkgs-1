From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ff2mpv: refactor
Date: Fri, 19 Jan 2024 02:42:14 +0000
Message-ID: <281239.rc1458217936@nixpkgs.nixlore.dev>
In-Reply-To: <281239.patch.8b6bc72049fe@nixpkgs.nixlore.dev>
References: <281239@nixpkgs.nixlore.dev> <281239.patch.8b6bc72049fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281239#discussion_r1458217936
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ff2mpv/default.nix b/pkgs/applications/misc/ff2mpv/default.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out/bin $out/lib/mozilla/native-messaging-hosts
> -    cp ff2mpv.py $out/bin
> +    cp ff2mpv.py ff2mpv $out/bin
>      cp ff2mpv.json $out/lib/mozilla/native-messaging-hosts
>    '';

```suggestion
    runHook postInstall
  '';
```
