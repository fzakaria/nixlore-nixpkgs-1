From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inngest: init at 1.11.13
Date: Fri, 06 Jun 2025 13:53:42 +0000
Message-ID: <414522.rc2132245855@nixpkgs.nixlore.dev>
In-Reply-To: <414522.patch.39b837e08596@nixpkgs.nixlore.dev>
References: <414522@nixpkgs.nixlore.dev> <414522.patch.39b837e08596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414522#discussion_r2132245855
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  subPackages = [ "cmd/" ];
> +
> +  meta = {
> +    description = "Queuing and orchestration for modern software teams";
> +    homepage = "https://www.inngest.com/";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ vivan ];

Adding `mainProgram` helps e.g. `nix run` to know which program to run

```suggestion
    maintainers = with lib.maintainers; [ vivan ];
    mainProgram = "inngest";
```
