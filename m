From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: Add vscodium:// URL handling
Date: Thu, 15 Feb 2024 22:10:39 +0000
Message-ID: <288425.rc1491728110@nixpkgs.nixlore.dev>
In-Reply-To: <288425.patch.11769cba5fcf@nixpkgs.nixlore.dev>
References: <288425@nixpkgs.nixlore.dev> <288425.patch.11769cba5fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288425#discussion_r1491728110
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -150,7 +150,8 @@ in
>      icon = "vs${executableName}";
>      startupNotify = true;
>      categories = [ "Utility" "TextEditor" "Development" "IDE" ];
> -    mimeTypes = [ "x-scheme-handler/vscode" ];
> +    mimeTypes = [ "x-scheme-handler/vscode"
> +    ] ++ lib.optional (executableName != "code") "x-scheme-handler/vs${executableName}";

```suggestion
    mimeTypes = [ 
      "x-scheme-handler/vscode"
    ] ++ lib.optionals (executableName != "code") [ 
      "x-scheme-handler/vs${executableName}"
    ];
```
