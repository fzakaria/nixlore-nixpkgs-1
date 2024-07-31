From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zap: changed to unix platform
Date: Wed, 31 Jul 2024 12:43:49 +0000
Message-ID: <310201.rc1698446468@nixpkgs.nixlore.dev>
In-Reply-To: <310201.patch.14e8a2449eda@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev> <310201.patch.14e8a2449eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201#discussion_r1698446468
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
> @@ -1,46 +1,82 @@
> [...]
> -
>    meta = with lib; {
>      homepage = "https://www.zaproxy.org/";
> -    description = "Java application for web penetration testing";
> +    description = "Open-source web application security scanner";
>      maintainers = with maintainers; [ mog rafael ];
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;

This package seems to be distributed as Java binary byte code, am I correct? If yes setting `meta.sourceProvenance` accordingly would be helpful.
```suggestion
    platforms = platforms.unix;
    sourceProvenance = with sourceTypes; [ binaryBytecode ];
```
