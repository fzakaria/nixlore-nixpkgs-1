From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.3.8 -> 4.4.0
Date: Tue, 24 Jun 2025 20:48:35 +0000
Message-ID: <414502.c3001819116@nixpkgs.nixlore.dev>
In-Reply-To: <414502@nixpkgs.nixlore.dev>
References: <414502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414502#issuecomment-3001819116
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe the changes related to nixfmt should be moved to a separate PR?

Makes sense.

> Can we add parameters that will allow us to activate referrer and other experimental features?

The referrer could just be set using `services.mastodon.extraConfig.ALLOW_REFERRER_ORIGIN = true`. I know this is true for a lot of other settings that we already have dedicated options for, but I'm really skeptical of adding even more abstractions to the Mastodon configuration interface.

That being said, I wonder wether one day we could have something like this:

```nix
{
  services.mastodon.settings = {
    SMTP_HOST = …;
    DB_HOST = …;
    …
  };
}
```

This would still enable us to document options and assert their values, but would enable new users to use [upstream documentation](https://docs.joinmastodon.org/admin/config/) to configure their Mastodon instance.
