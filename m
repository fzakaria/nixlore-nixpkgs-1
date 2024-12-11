From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux-show-player: init at 0.6.4
Date: Wed, 11 Dec 2024 00:52:55 +0000
Message-ID: <362243.rc1879152936@nixpkgs.nixlore.dev>
In-Reply-To: <362243.patch.c997b662dc42@nixpkgs.nixlore.dev>
References: <362243@nixpkgs.nixlore.dev> <362243.patch.c997b662dc42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362243#discussion_r1879152936
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "JACK Audio Connection Kit (JACK) Client for Python";
> +    homepage = "https://jackclient-python.readthedocs.io/";
> +    changelog = "https://jackclient-python.readthedocs.io/en/${version}/version-history.html";
> +    license = with lib.licenses; [ mit ];
> +    maintainers = with lib.maintainers; [ pluiedev ];

```suggestion
    maintainers = with lib.maintainers; [ pluiedev ];
    platforms = lib.intersectLists python.meta.platforms libjack2.meta.platforms;
```
