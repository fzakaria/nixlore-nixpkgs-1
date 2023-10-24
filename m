From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/bitcraze: init, cfclient: init at 2023.6
Date: Tue, 24 Oct 2023 13:15:59 +0000
Message-ID: <263132.rc1370139184@nixpkgs.nixlore.dev>
In-Reply-To: <263132.patch.7a763538afa1@nixpkgs.nixlore.dev>
References: <263132@nixpkgs.nixlore.dev> <263132.patch.7a763538afa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263132#discussion_r1370139184
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bitcraze-udev-rules/default.nix b/pkgs/os-specific/linux/bitcraze-udev-rules/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "bitcraze-udev-rules";
> +  version = "0.1.23";
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/udev/rules.d
> +    cp ${./99-bitcraze.rules} $out/lib/udev/rules.d/99-bitcraze.rules

[Don't forget the hooks (see checklist) :)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages)

Also, creating dirs and moving files can be done in one step with `install`

```suggestion
    runHook preInstall
    
    install -Dm444 ${./99-bitcraze.rules} $out/lib/udev/rules.d/99-bitcraze.rules
    
    runHook postInstall
```
