From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json-sort-cli: init at 2.0.2
Date: Thu, 16 Jan 2025 12:28:09 +0000
Message-ID: <374206.rc1918390509@nixpkgs.nixlore.dev>
In-Reply-To: <374206.patch.e2f645971d75@nixpkgs.nixlore.dev>
References: <374206@nixpkgs.nixlore.dev> <374206.patch.e2f645971d75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374206#discussion_r1918390509
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json-sort-cli/package.nix b/pkgs/by-name/js/json-sort-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = with lib; {
> +    description = "CLI interface to json-stable-stringify.";
> +    homepage = "https://github.com/tillig/json-sort-cli";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ hasnep ];
> +    platforms = nodejs.meta.platforms;
> +    mainProgram = "json-sort";
> +  };

```suggestion
  meta = {
    description = "CLI interface to json-stable-stringify.";
    homepage = "https://github.com/tillig/json-sort-cli";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ hasnep ];
    inherit (nodejs.meta) platforms;
    mainProgram = "json-sort";
  };
```
