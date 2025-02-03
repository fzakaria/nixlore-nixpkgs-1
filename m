From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moonlight: init at 1.3.9; discord: added option to inject moonlight client mod; maintainers: add ilys
Date: Mon, 03 Feb 2025 08:39:11 +0000
Message-ID: <378711.rc1938983449@nixpkgs.nixlore.dev>
In-Reply-To: <378711.patch.c13d37adc328@nixpkgs.nixlore.dev>
References: <378711@nixpkgs.nixlore.dev> <378711.patch.c13d37adc328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378711#discussion_r1938983449
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -62,6 +62,8 @@
>    openasar,
>    withVencord ? false,
>    vencord,
> +  withMoonlight ? false,

I assume this is incompatible with Vencord. Could you add an assertion to the beginning of this derivation to catch cases where both are enabled?

i.e.:
```nix
assert lib.assertMsg (!(withMoonlight && withVencord)) "discord: Moonlight and Vencord can not be enabled at the same time";
```
