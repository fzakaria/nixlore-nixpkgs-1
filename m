From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect Documentation: PostgreSQL
Date: Sat, 14 Jun 2025 09:15:58 +0000
Message-ID: <416595.c2972527893@nixpkgs.nixlore.dev>
In-Reply-To: <416595@nixpkgs.nixlore.dev>
References: <416595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416595#issuecomment-2972527893
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the string `"postgresql"` in `package = mkPackageOption pkgs "postgresql" { ` is the default, right?

Seems like the docs need to be adjusted, yes.

Edit: To be precise: The mkPackageOption has a `default` option which *defaults* to `name`:

```
  mkPackageOption =
    pkgs: name:
    {
      nullable ? false,
      default ? name,
      example ? null,
      extraDescription ? "",
      pkgsText ? "pkgs",
    }:
```
