From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbucket-cli: init at 1.0.0
Date: Sun, 22 Sep 2024 15:02:06 +0000
Message-ID: <343292.rc1770574061@nixpkgs.nixlore.dev>
In-Reply-To: <343292.r2320872195@nixpkgs.nixlore.dev>
References: <343292@nixpkgs.nixlore.dev> <343292.r2320872195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343292#discussion_r1770574061
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bitbucket-cli/default.nix b/pkgs/applications/version-management/bitbucket-cli/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A Bitbucket Enterprise CLI";
> +    homepage = "https://github.com/swisscom/bitbucket-cli";
> +    mainProgram = "bin/${pname}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ attila ];
> +    platforms = with platforms; linux ++ darwin;

```suggestion
  meta = {
    description = "Bitbucket Enterprise CLI";
    homepage = "https://github.com/swisscom/bitbucket-cli";
    mainProgram = "bitbucket-cli";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ attila ];
    platforms = with lib.platforms; linux ++ darwin;
```
