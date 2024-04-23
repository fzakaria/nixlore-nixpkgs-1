From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running `nixos-rebuild` throws an error about an empty default.nix for the `nixos-23.11` derivation.
Date: Tue, 23 Apr 2024 00:38:33 +0000
Message-ID: <286271.c2071177568@nixpkgs.nixlore.dev>
In-Reply-To: <286271@nixpkgs.nixlore.dev>
References: <286271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286271#issuecomment-2071177568
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm... looking at the issue, I think there's a strong clue in the metadata from `nix-info`. The clue is how it failed to list the root user's channels.

I concur with @eclairevoyant's observation, *something* is up around your channels and/or store.

You should also share the exact wording of the error with `nixos-rebuild`.

```
       at /nix/store/28gf2417jpqcp0zazn0rh0nqr5xw7g58-env-manifest.nix:1:1:

            1|
             | ^
```

This shouldn't be an empty file.

And I think it's highly suspicious here that you have *two* empty files being problems.
