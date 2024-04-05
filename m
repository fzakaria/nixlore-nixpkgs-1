From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crabfit: init at unstable-2023-08-02
Date: Fri, 05 Apr 2024 08:30:13 +0000
Message-ID: <300917.rc1553184485@nixpkgs.nixlore.dev>
In-Reply-To: <300917.rc1552057800@nixpkgs.nixlore.dev>
References: <300917@nixpkgs.nixlore.dev> <300917.rc1552057800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300917#discussion_r1553184485
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crabfit-frontend/package.nix b/pkgs/by-name/cr/crabfit-frontend/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  sourceRoot = "source/frontend";
> +
> +  patches = [
> +    ./01-localfont.patch
> +    ./02-standalone-app.patch
> +    ./03-frontend-url.patch
> +  ];

I opened PRs for the standalone-app and listening-address patches, I'm not sure about the one for using a local version of the karla, as it is patched the same way in other packages. For the frontend url, it is a hacky way to do it and I don't want to upstream this mess, it should be possible to use interpolation (c.f. https://www.i18next.com/translation-function/interpolation ) to do it correctly but I don't have the time to do it right now
