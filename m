From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] digikam: modernize, update, and use Qt 6; libsForQt5.libqtav: drop
Date: Tue, 23 Jul 2024 19:13:30 +0000
Message-ID: <329470.rc1688583195@nixpkgs.nixlore.dev>
In-Reply-To: <329470.rc1688547936@nixpkgs.nixlore.dev>
References: <329470@nixpkgs.nixlore.dev> <329470.rc1688547936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329470#discussion_r1688583195
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
> @@ -1,149 +1,213 @@
> [...]
> -    homepage = "https://www.digikam.org";
> -    maintainers = with maintainers; [ ];
> -    platforms = platforms.linux;
> +  meta = {
> +    description = "Photo management application";
> +    homepage = "https://www.digikam.org/";
> +    changelog = "${finalAttrs.src.meta.homepage}-/blob/master/project/NEWS.${finalAttrs.version}";
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

The manual doesn’t say that you shouldn’t define `sourceProvenance` like this. It just says that it currently doesn’t mean anything more than the empty string. But to humans, it clearly does, I think.

Do you mind if I ask on Matrix for opinions about this? If people are strongly against having this in there then I can remove it, but I do suspect we’re going to hopefully end up in a world where we expect everything to define `sourceProvenance` and I’d rather document it now than for there to be one more package that will need inspection and annotation later.
