From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Wed, 25 Jun 2025 18:28:55 +0000
Message-ID: <412668.rc2167349924@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2167349924
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,188 @@
> [...]
> +              };
> +            };
> +            endpoints = {
> +              custom = [
> +                {
> +                  name = "OpenRouter";
> +                  # Note that the following $ should be escaped with a backslash, not '''
> +                  apiKey = "''${OPENROUTER_KEY}";

```suggestion
                  # The $ is escaped in the nix string to get a literal $ character
                  # rather than referring to a variable in nix
                  apiKey = "\''${OPENROUTER_KEY}";
```

I understand what was attempted here but it's not necessary. '' wont appear in the final string, then for a real example you'll want a backslash, and in `''` you don't need a backslash second one to escape it either.

---

open `nix repl` to test

before:
```nix
let print = s: builtins.trace ("\n\n"+s+"\n\n") null; in print ''
{
  # Note that the following $ should be escaped with a backslash, not '''
  something = "''${OPENROUTER_KEY}";
}
''
```

becomes:

```nix
{
  # Note that the following $ should be escaped with a backslash, not ''
  something = "${OPENROUTER_KEY}";
}
```

after:
```nix
let print = s: builtins.trace ("\n\n"+s+"\n\n") null; in print ''
{
  something = "\''${OPENROUTER_KEY}";
}
''
```

becomes:
```nix
{
  something = "\${OPENROUTER_KEY}";
}
```
