From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/open-webui: open-webui functions do not work if they require any deps outside of what the core app provides
Date: Sat, 02 Aug 2025 01:43:51 +0000
Message-ID: <422030.c3146105303@nixpkgs.nixlore.dev>
In-Reply-To: <422030@nixpkgs.nixlore.dev>
References: <422030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422030#issuecomment-3146105303
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the mean-time, you can use an override like this:
```nix
services.open-webui = {
    ...
    package = pkgs.open-webui.overrideAttrs (old: {
      propagatedBuildInputs = old.propagatedBuildInputs ++ (with pkgs.python3Packages; [requests tiktoken...]);
    });
    ...
};
```
