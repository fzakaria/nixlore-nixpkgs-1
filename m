From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vidcutter: init at 6.0.5.3
Date: Tue, 05 Nov 2024 20:43:02 +0000
Message-ID: <353504.rc1829976544@nixpkgs.nixlore.dev>
In-Reply-To: <353504.rc1829548910@nixpkgs.nixlore.dev>
References: <353504@nixpkgs.nixlore.dev> <353504.rc1829548910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353504#discussion_r1829976544
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vidcutter/package.nix b/pkgs/by-name/vi/vidcutter/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    qt5.qtwayland
> +  ];
> +
> +  propagatedBuildInputs = [
> +    ffmpeg
> +    mediainfo
> +  ];
> +

I have to confess, that was my first solution. :innocent:
Then while studying `buildPythonApplication` I discovered `propagatedBuildInputs` being added to `PATH` and found it nicer. But of course it is a misuse and I will revert to the canonical version :)

Maybe there should be a `runtimeInputs` and if it is non empty and `mainProgram` is set we apply `wrapProgram` and set `PATH` to `runtimeInputs` plus other `makeWrapperArgs`..? Maybe as a `setupPathHook`?
