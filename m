From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modrinth doesn't launch on unstable channel
Date: Mon, 20 Jan 2025 00:43:29 +0000
Message-ID: <359820.c2601110696@nixpkgs.nixlore.dev>
In-Reply-To: <359820@nixpkgs.nixlore.dev>
References: <359820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359820#issuecomment-2601110696
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not tested, but I believe something like this should work

```nix
{ pkgs, ... }:

{
  environment.systemPackages = [
    (pkgs.modrinth-app.overrideAttrs (oldAttrs: {
      buildCommand =
        ''
          gappsWrapperArgs+=(
             --set GDK_BACKEND x11
             --set OTHER_ENVVAR VALUE
          )
        ''
        + oldAttrs.buildCommand;
    }))
  ];
}
```

(with `OTHER_ENVVAR` and `VALUE` being placeholders for anything else you may want to set)
