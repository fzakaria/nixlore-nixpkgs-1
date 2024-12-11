From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux-show-player: init at 0.6.4
Date: Wed, 11 Dec 2024 00:53:19 +0000
Message-ID: <362243.rc1879153206@nixpkgs.nixlore.dev>
In-Reply-To: <362243.patch.edaedebcd01c@nixpkgs.nixlore.dev>
References: <362243@nixpkgs.nixlore.dev> <362243.patch.edaedebcd01c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362243#discussion_r1879153206
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyalsa/default.nix b/pkgs/development/python-modules/pyalsa/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Python bindings for the Advanced Linux Sound Architecture (ALSA)";
> +    homepage = "http://www.alsa-project.org";
> +    license = with lib.licenses; [ lgpl2Plus ];
> +    maintainers = with lib.maintainers; [ pluiedev ];

```suggestion
    maintainers = with lib.maintainers; [ pluiedev ];
    platforms = lib.intersectLists alsa-lib.meta.platforms python.meta.platforms;
```
