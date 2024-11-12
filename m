From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airdrop-cli: init at 0-unstable-2024-04-13
Date: Tue, 12 Nov 2024 12:04:12 +0000
Message-ID: <355209.rc1837987797@nixpkgs.nixlore.dev>
In-Reply-To: <355209.patch.8ea963f28d94@nixpkgs.nixlore.dev>
References: <355209@nixpkgs.nixlore.dev> <355209.patch.8ea963f28d94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355209#discussion_r1837987797
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airdrop-cli/package.nix b/pkgs/by-name/ai/airdrop-cli/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Use Airdrop from the CLI on macOS written in Swift";
> +    homepage = "https://github.com/vldmrkl/airdrop-cli";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ enzime ];
> +    mainProgram = "airdrop";

```suggestion
    platforms = lib.platforms.darwin;
    mainProgram = "airdrop";
```
Not sure if this is `lib.platform.darwin`, but I wasn't able to build the package on x86_64-linux.
