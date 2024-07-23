From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: Add settings to comply with RFC42
Date: Tue, 23 Jul 2024 19:08:26 +0000
Message-ID: <316111.rc1688571163@nixpkgs.nixlore.dev>
In-Reply-To: <316111.patch.58cb4b15ef92@nixpkgs.nixlore.dev>
References: <316111@nixpkgs.nixlore.dev> <316111.patch.58cb4b15ef92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316111#discussion_r1688571163
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -26,10 +26,103 @@ let
> [...]
> +  renderSingleValue = settingName: settingValue: "  ${settingName} " +
> +    (if lib.isInt settingValue then toString settingValue
> +    else if lib.isString settingValue then settingValue
> +    else if lib.isBool settingValue && settingValue then "yes"
> +    else if lib.isBool settingValue && !settingValue then "no"
> +    else if lib.isList settingValue && builtins.elem settingName commaSeparatedSettings then builtins.concatStringsSep "," settingValue
> +    else if lib.isList settingValue && builtins.elem settingName spaceSeparatedSettings then builtins.concatStringsSep " " settingValue
> +    else if lib.isList settingValue then throw "list value for unknown key ${settingName}: ${(lib.generators.toPretty {}) settingValue}"

I do wonder if it isn't a little nicer to do the `isX` invocations once:

```nix
if isBool settingValue then
  if settingValue then "yes" else "no"
else if isList settingValue then
  if elem settingName commaSeparatedSettings then "..."
  else "..."
else "..."
```

Since this isn't a hot code-path I'm not even sure if that makes such a big different, so this is optional.
