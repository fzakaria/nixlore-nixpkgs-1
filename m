From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor: undefined variable 'flatten'
Date: Wed, 01 Jan 2025 19:22:27 +0000
Message-ID: <369847.c2567118778@nixpkgs.nixlore.dev>
In-Reply-To: <369847@nixpkgs.nixlore.dev>
References: <369847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369847#issuecomment-2567118778
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tor module is still broken:

```
❯ nixos-rebuild build --flake ./
building the system configuration...
error:
       … while calling the 'head' builtin
         at /nix/store/xbjq4chs0ssjkvv2v3111pmw63wxfmkr-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/xbjq4chs0ssjkvv2v3111pmw63wxfmkr-source/lib/modules.nix:846:9:
          845|     in warnDeprecation opt //
          846|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value
;
             |         ^
          847|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/xbjq4chs0ssjkvv2v3111pmw63wxfmkr-source/nixos/mo
dules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/xbjq4chs0ssjkvv2v3111pmw63wxfmkr-source/nixos/mo
dules/services/security/tor.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'optional'
       at /nix/store/xbjq4chs0ssjkvv2v3111pmw63wxfmkr-source/nixos/modules/services/security/tor.nix:12
07:14:
         1206|           ++ lib.optionals (o.settings.HiddenServiceVersion != 2) [
         1207|             (optional (o.settings.HiddenServiceAuthorizeClient != null) ''
             |              ^
         1208|               HiddenServiceAuthorizeClient is used in the HiddenService: ${n}

```

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.10, NixOS, 25.05 (Warbler), 25.05.20241127.de7c32b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `346617354cd68deadd2d2a1bcda7831fa13d733b`
