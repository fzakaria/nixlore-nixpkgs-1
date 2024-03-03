From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Implement runtime-substitution JSON format
Date: Sun, 03 Mar 2024 17:10:03 +0000
Message-ID: <293034.c1975233025@nixpkgs.nixlore.dev>
In-Reply-To: <293034@nixpkgs.nixlore.dev>
References: <293034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293034#issuecomment-1975233025
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A syntax like this seems quite feasible. Wdyt?

```
systemd.services.foo.credentialFiles.magicCookie = "/run/foo";
systemd.services.foo.credentialFiles.authToken = "/run/bar";
services.foo.settings = mkPlaceholders ({ magicCookie, authToken }: {
    session.magicCookie = magicCookie;
    defaults.auth.token = authToken;
    # ... more configs may also use the above injected placeholders if needed ...
  });
```

`mkPlaceholders = value: { _type = "fromPlaceholders"; inherit value; };`
EDIT: added `mkPlaceholders`
