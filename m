From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.settings.system-features cannot be appended to while keeping the default values
Date: Wed, 12 Feb 2025 15:50:26 +0000
Message-ID: <379764.c2654123975@nixpkgs.nixlore.dev>
In-Reply-To: <379764@nixpkgs.nixlore.dev>
References: <379764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379764#issuecomment-2654123975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should probably be like this:

```nix
nix.settings.system-features = lib.mkForce (nix.settings.system-features ++ [ "custom-feature" ]);
```

> Is there a way to remove or add an single item to this list without redefining from scratch?

Removing no but adding could be done with mkDefault if we do the change.
