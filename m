From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Wed, 05 Jun 2024 15:51:33 +0000
Message-ID: <306767.rc1628030773@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r1628030773
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd/package.nix b/pkgs/by-name/pd/pd/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +      Supported romIDs are `${lib.generators.toPretty {} roms}`.
> +
> +      `ntsc-final` the default as it is the only recommended one by upstream.
> +    '';
> +    mainProgram = binName;
> +    platforms = [ "i686-linux" "x86_64-linux" ];
> +    maintainers = with maintainers; [ PaulGrandperrin ];
> +    license = with licenses; [

```suggestion
    maintainers = with lib.maintainers; [ PaulGrandperrin ];
    license = with lib.licenses; [
```
