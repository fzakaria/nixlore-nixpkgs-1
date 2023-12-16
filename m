From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: add xdg-utils to PATH
Date: Sat, 16 Dec 2023 00:37:47 +0000
Message-ID: <273829.rc1428612175@nixpkgs.nixlore.dev>
In-Reply-To: <273829.rc1425010368@nixpkgs.nixlore.dev>
References: <273829@nixpkgs.nixlore.dev> <273829.rc1425010368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273829#discussion_r1428612175
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -95,6 +96,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optionals (!webviewSupport) ["-DWEBVIEW_PROVIDER:STRING=none"]
>    ;
>  
> +  qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ xdg-utils ]}" ];

Could do, but IMO this makes it less readable for no real gain given there's only one package being added to the path. How about the following instead:

```nix
  qtWrapperArgs = [
    "--prefix PATH : ${lib.makeBinPath [ xdg-utils ]}"
  ];
```
