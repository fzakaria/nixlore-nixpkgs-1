From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Implement runtime-substitution JSON format
Date: Sun, 03 Mar 2024 18:14:29 +0000
Message-ID: <293034.c1975249979@nixpkgs.nixlore.dev>
In-Reply-To: <293034@nixpkgs.nixlore.dev>
References: <293034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293034#issuecomment-1975249979
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the benefit of `mkPlaceholders` over our solution?

It saves users/module authors from calling the placeholder per file, and it would have to defer the chosen mechanism to a different option.
My example wasn't accurate. Probably still needs adjustment. How about:
```nix
systemd.services.foo.secretPlaceholders.magicCookie.file = "/run/foo";
systemd.services.foo.secretPlaceholders.authToken.systemdCredential = "bar";  # as opposed to implied default "authToken" ie <name>, perhaps
services.foo.settings = mkPlaceholders ({ magicCookie, authToken }: {
    session.magicCookie = magicCookie;
    defaults.auth.token = authToken;
    # ... more configs may also use the above injected placeholders if needed ...
  });

```
Maybe the placeholders option should be provided by the `foo` module instead, allowing reuse between units if needed.
```nix
services.foo.secrets.magicCookie.file = "/run/foo";
services.foo.secrets.authToken.systemdCredential = "bar";
services.foo.settings = mkPlaceholders ({ magicCookie, authToken }: {
    session.magicCookie = magicCookie;
    defaults.auth.token = authToken;
  });
```
I'd have to play around with it a bit more to make a more informed suggestion, but I hope this is useful somehow.

---------

> "higher-order" format type, i.e. `formats.withPlaceholders formats.json`

Isn't the replacement process too format-dependent?
If you could pull it off, it'd probably be a bit messy because of that. Might be preferable to just factor out helper logic that can be called by the individual formats. Maybe `findSubstitutions` could be factored out, but even then I'm not certain that it's worth the risk of having callers with conflicting requirements. For YAML it's probably ok, but for TOML I already doubt it. It's not that similar to JSON in reality.
