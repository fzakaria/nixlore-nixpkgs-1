From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: Add settings to comply with RFC42
Date: Tue, 23 Jul 2024 19:08:59 +0000
Message-ID: <316111.rc1688572560@nixpkgs.nixlore.dev>
In-Reply-To: <316111.patch.58cb4b15ef92@nixpkgs.nixlore.dev>
References: <316111@nixpkgs.nixlore.dev> <316111.patch.58cb4b15ef92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316111#discussion_r1688572560
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -26,10 +26,103 @@ let
> [...]
> +    (if lib.isInt settingValue then toString settingValue
> +    else if lib.isString settingValue then settingValue
> +    else if lib.isBool settingValue && settingValue then "yes"
> +    else if lib.isBool settingValue && !settingValue then "no"
> +    else if lib.isList settingValue && builtins.elem settingName commaSeparatedSettings then builtins.concatStringsSep "," settingValue
> +    else if lib.isList settingValue && builtins.elem settingName spaceSeparatedSettings then builtins.concatStringsSep " " settingValue
> +    else if lib.isList settingValue then throw "list value for unknown key ${settingName}: ${(lib.generators.toPretty {}) settingValue}"
> +    else throw "unsupported value for key `${settingName}`: ${(lib.generators.toPretty {}) settingValue}")

I don't think you'll need the brackets around `toPretty` here?
