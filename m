From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hostapd: remove managementFrameProtection in favour of clearer default
Date: Mon, 30 Oct 2023 13:56:57 +0000
Message-ID: <263138.c1785258652@nixpkgs.nixlore.dev>
In-Reply-To: <263138@nixpkgs.nixlore.dev>
References: <263138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263138#issuecomment-1785258652
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, It's quite tricky because the usual functions do not work. You can use `warnings` to emulate the behavior, like:
```nix
{
    warnings =
      builtins.filter (x: x != null) (
        flip mapAttrsToList cfg.users (name: user:
          if user.passwordFile != null then
            ''The option `users.users."${name}".passwordFile' has been renamed to `users.users."${name}".hashedPasswordFile'.''
          else null)
      );
}
```
