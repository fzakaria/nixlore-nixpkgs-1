From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squawk-chat: init at 0.2.3
Date: Sat, 20 Apr 2024 15:36:36 +0000
Message-ID: <286873.rc1573320126@nixpkgs.nixlore.dev>
In-Reply-To: <286873.patch.cfed7566fadf@nixpkgs.nixlore.dev>
References: <286873@nixpkgs.nixlore.dev> <286873.patch.cfed7566fadf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286873#discussion_r1573320126
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squawk-chat/package.nix b/pkgs/by-name/sq/squawk-chat/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "squawk";
> +    homepage = "https://git.macaw.me/blue/squawk";
> +    license = licenses.gpl3;
> +    platforms = with platforms; linux;
> +    maintainers = with maintainers; [ annoyingrains ];
> +    mainProgram = "squawk";

```suggestion
    mainProgram = "squawk-chat";
```

@AnnoyingRain5 checks are failing, please look at `pkgs/by-name` check [details](https://github.com/NixOS/nixpkgs/actions/runs/7945784692/job/21692824839?pr=286873).

Looks like this package name is taken, i've found it via [search.nixos.org](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=squawk). I think it should be renamed, as well as executable should be renamed to avoid conflicts with existing package.
