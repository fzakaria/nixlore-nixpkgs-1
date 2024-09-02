From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleep: init at 0.0.7
Date: Mon, 02 Sep 2024 08:17:34 +0000
Message-ID: <321599.rc1740509023@nixpkgs.nixlore.dev>
In-Reply-To: <321599.patch.0aded5b759aa@nixpkgs.nixlore.dev>
References: <321599@nixpkgs.nixlore.dev> <321599.patch.0aded5b759aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321599#discussion_r1740509023
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleep/package.nix b/pkgs/by-name/bl/bleep/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    license = lib.licenses.mit;
> +    description = "Bleeping fast scala build tool";
> +    mainProgram = "bleep";
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];

You should probably directly reference the ones in https://github.com/NixOS/nixpkgs/blob/master/lib/systems/doubles.nix

```suggestion
    platforms = with lib.platforms [
      x86_64-linux
      x86_64-darwin
      aarch64-darwin
    ];
```
