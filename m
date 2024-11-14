From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 19:46:52 +0000
Message-ID: <355785.rc1842804364@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1841994520@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1841994520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842804364
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/porn-vault.sh b/pkgs/by-name/po/porn-vault/porn-vault.sh

> I don’t see how I’d add the script to the wrapper in postFixup, because the script is what’s being wrapped in there.

Instead of using `wrapProgram`, you can use `makeWrapper`.
Some examples: 

- https://github.com/NixOS/nixpkgs/blob/57533f358a4af40d9345c5ffc84988d033c1aac8/pkgs/by-name/sh/shadcn/package.nix#L58-L60
- https://github.com/NixOS/nixpkgs/blob/57533f358a4af40d9345c5ffc84988d033c1aac8/pkgs/by-name/ba/bash-language-server/package.nix#L51-L54
- https://github.com/NixOS/nixpkgs/blob/57533f358a4af40d9345c5ffc84988d033c1aac8/pkgs/by-name/wr/wrangler/package.nix#L79-L83



> Additionally, the reason the launch script is a separate file as opposed to being inside some phase of the derivation is that if it’s not a separate file Nix will try to substitute i a n d (mktemp) on buildtime, which breaks it.

Nix would substitute `${...}` not `$(...)`. Either way, you can prevent nix from doing that by escaping these cases. 

In your case, it would look like this:

```nix
pkgs.writeShellApplication {
  name = "porn-vault-setup";

  text = ''
    cd "$(mktemp -d)"
    for i in ${finalAttrs.finalPackage}/share/porn-vault/*; do
      ln -s $i .
    done
    [[ -z "''${PV_CONFIG_FOLDER}" ]] || install -Dm111 ${lib.getExe izyy} $PV_CONFIG_FOLDER/izzy
  '';
}
```
