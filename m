From: "trzpiot" <trzpiot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logseq-webapp: init; logseq-webapp: init at 0.10.3
Date: Mon, 11 Dec 2023 14:42:48 +0000
Message-ID: <273532.rc1422563121@nixpkgs.nixlore.dev>
In-Reply-To: <273532@nixpkgs.nixlore.dev>
References: <273532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273532#discussion_r1422563121
X-GitHub-Login: trzpiot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3173,6 +3173,8 @@ with pkgs;
>  
>    logseq = callPackage ../applications/misc/logseq { };
>  
> +  logseq-webapp = callPackage ../applications/misc/logseq/web-app.nix { };

It's a different package, so a new directory and renaming the Nix file to `default.nix` should be fine. :smiley: 

```suggestion
  logseq-webapp = callPackage ../applications/misc/logseq-web/default.nix { };
```

Or maybe even better to create sub-directories `web` and `desktop`.
