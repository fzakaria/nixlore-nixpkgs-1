From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: rocksdb as default storage
Date: Mon, 10 Jun 2024 20:10:38 +0000
Message-ID: <315908.c2159198286@nixpkgs.nixlore.dev>
In-Reply-To: <315908@nixpkgs.nixlore.dev>
References: <315908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315908#issuecomment-2159198286
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Shawn8901 (2024-06-10 21:41:31)
> I had problems setting this as it still tried to set up the legacy
> blob storage (as its defined in the module like that)

It should be working with the `storage.blob = "db"` as set above.
(I'm using that for my own deployment).

> and also the preStart does not work correctly in such cases.

The `db` directory would indeed need to be created manually.

> I would have expected something like that 
> ```nix
>     useLegacyStorage = mkOption {
>       type = types.bool;
>       description = ''
>         Defines if the legacy storage should be used instead rocksdb
>       '';
>       default = versionOlder config.system.stateVersion "24.11";
>     };
> ```
> 
> Which would to basically the same, but one could override that
> externally, in case one knows better, thats the reason why i am
> asking, if there was a specific reason not to use an option for that.

This particular option will be a bit too rigid for future changes
(when we'll have multiple "legacy" storage).

That said, we could have a "local" stateVersion option for this module,
defaulting to the system's stateVersion.

I don't see other modules having a similar option, but I believe it would
be useful for both upgrading and for new deployments importing the module
from the unstable channel on 24.05 and wishing to use the new defaults.

> Is there a way to prevent the modules setting of the legacy storage
> with your code that i dont see atm?

Using the override as in my previous message,
which is the one I'm using on my own setup.

A stateVersion option local to the module would cover that as well.
