From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpodder2go: init at 0.2.0
Date: Fri, 02 Aug 2024 03:20:02 +0000
Message-ID: <331658.rc1701147654@nixpkgs.nixlore.dev>
In-Reply-To: <331658@nixpkgs.nixlore.dev>
References: <331658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331658#discussion_r1701147654
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpodder2go/default.nix b/pkgs/applications/misc/gpodder2go/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  CGO_ENABLED = 0;
> +
> +  meta = with lib; {
> +    description = "Single Binary Podcast Subscription Management";
> +    homepage = "https://github.com/oxtyped/gpodder2go";
> +    license = licenses.agpl3Plus;
> +    maintainers = with maintainers; [ foehammer ];

```suggestion
  meta = {
    description = "Single Binary Podcast Subscription Management";
    homepage = "https://github.com/oxtyped/gpodder2go";
    license = lib.licenses.agpl3Plus;
    maintainers = with lib.maintainers; [ foehammer ];
    mainProgram = "gpodder2go";
```
