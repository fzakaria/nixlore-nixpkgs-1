From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud-client-bin: init at 3.13.0
Date: Thu, 02 May 2024 16:00:14 +0000
Message-ID: <308426.rc1587884244@nixpkgs.nixlore.dev>
In-Reply-To: <308426@nixpkgs.nixlore.dev>
References: <308426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308426#discussion_r1587884244
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client-bin/generic.nix b/pkgs/applications/networking/nextcloud-client-bin/generic.nix
> @@ -0,0 +1,50 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://nextcloud.com";
> +    license = licenses.gpl2Plus;
> +    maintainers = [  ];
> +    platforms = platforms.darwin;
> +    mainProgrm = "nextcloud";

```suggestion
  meta = {
    homepage = "https://nextcloud.com";
    license = lib.licenses.gpl2Plus;
    maintainers = [  ];
    platforms = lib.platforms.darwin;
    mainProgrm = "nextcloud";
```

Using `with` is not recommended. https://nix.dev/guides/best-practices.html#with-scopes
