From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigma-file-manager: init at 1.7.0
Date: Fri, 15 Dec 2023 22:45:56 +0000
Message-ID: <273954.rc1428560752@nixpkgs.nixlore.dev>
In-Reply-To: <273954.patch.4b97f4964448@nixpkgs.nixlore.dev>
References: <273954@nixpkgs.nixlore.dev> <273954.patch.4b97f4964448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273954#discussion_r1428560752
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sigma-file-manager/package.nix b/pkgs/by-name/si/sigma-file-manager/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
> +    '';
> +
> +  meta = with lib; {
> +    description = "An open-source, quickly evolving, modern file manager (explorer / finder) app";
> +    homepage = "https://github.com/aleksey-hoffman/sigma-file-manager";
> +    platforms = [ "x86_64-linux" ];
> +    license = licenses.agpl3Plus;

The license is wrong (:
```suggestion
    license = with licenses; [ gpl3Only lgpl21Plus llgpl21 ]; // project; ffmpeg; 7-zip
```
