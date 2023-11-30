From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] endlines: init at 1.9.2
Date: Thu, 30 Nov 2023 20:00:50 +0000
Message-ID: <271173.rc1411200326@nixpkgs.nixlore.dev>
In-Reply-To: <271173.patch.8f7b83c569e5@nixpkgs.nixlore.dev>
References: <271173@nixpkgs.nixlore.dev> <271173.patch.8f7b83c569e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271173#discussion_r1411200326
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/endlines/package.nix b/pkgs/by-name/en/endlines/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +    meta = with lib; {
> +      homepage = "https://github.com/mdolidon/endlines";
> +      description = "Easy conversion between new-line conventions";
> +      license = licenses.asl20;
> +      maintainers = with maintainers; [zedseven];
> +      mainProgram = "endlines";
> +      platforms = platforms.unix;

```suggestion
    meta = {
      homepage = "https://github.com/mdolidon/endlines";
      description = "Easy conversion between new-line conventions";
      license = lib.licenses.asl20;
      maintainers = with lib.maintainers; [ zedseven ];
      mainProgram = "endlines";
      platforms = lib.platforms.unix;
```

https://nix.dev/guides/best-practices.html#with-scopes
