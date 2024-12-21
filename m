From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Allow setting arbitrary console modes
Date: Sat, 21 Dec 2024 22:59:04 +0000
Message-ID: <332239.rc1894699818@nixpkgs.nixlore.dev>
In-Reply-To: <332239.patch.5faa9e1877c7@nixpkgs.nixlore.dev>
References: <332239@nixpkgs.nixlore.dev> <332239.patch.5faa9e1877c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332239#discussion_r1894699818
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -274,26 +274,32 @@ in
> [...]
> +        either (enum [
> +          "0"
> +          "1"
> +          "2"
> +          "auto"
> +          "max"
> +          "keep"
> +        ]) ints.unsigned;

My recommendation would be something along the lines of:

```nix
type = if versionAtLeast config.system.stateVersion "25.05" then
 types.enum [
        "0"
        "1"
        "2"
        "5"
        "auto"
        "max"
        "keep"
      ];
else
 with types;
        either (enum [
          "0"
          "1"
          "2"
          "auto"
          "max"
          "keep"
        ]) ints.unsigned;
```

which would then rigidly enforce the type signature on 25.05 and above. We could also introduce an assertion that checks `cfg` for values that are deprecated in 25.05, and throw an error upon evaluation.

It's worth bearing in mind #340597 here too.

Thoughts?
