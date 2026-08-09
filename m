From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/open-webui: open-webui functions do not work if they require any deps outside of what the core app provides
Date: Sun, 09 Aug 2026 12:43:37 +0000
Message-ID: <422030.c5231581341@nixpkgs.nixlore.dev>
In-Reply-To: <422030@nixpkgs.nixlore.dev>
References: <422030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422030#issuecomment-5231581341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up doing this:

```nix
package = pkgs.open-webui.overridePythonAttrs (old: {
  doCheck = false;
  dependencies = old.dependencies ++ old.optional-dependencies.postgres;
});
```
