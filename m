From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.codeium: init at 1.6.13
Date: Tue, 02 Jan 2024 06:50:36 +0000
Message-ID: <278201.rc1439188876@nixpkgs.nixlore.dev>
In-Reply-To: <278201.rc1439185181@nixpkgs.nixlore.dev>
References: <278201@nixpkgs.nixlore.dev> <278201.rc1439185181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278201#discussion_r1439188876
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = pkgs.codeium.meta // {
> +    description = "Free, ultrafast Copilot alternative for Emacs";
> +    homepage = "https://github.com/Exafunction/codeium.el";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ running-grass ];
> +    platforms = pkgs.codeium.meta.platforms;

You're using `codeium.meta` as a base, and merging on custom things on top of that attrset: https://github.com/NixOS/nixpkgs/pull/278201/files#.

This means that `platforms` _already_ has the value of `pkgs.codeium.meta.platforms;`, and you can just remove this line altogether.
