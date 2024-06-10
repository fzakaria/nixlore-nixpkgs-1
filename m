From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: rocksdb as default storage
Date: Mon, 10 Jun 2024 19:41:10 +0000
Message-ID: <315908.c2159153845@nixpkgs.nixlore.dev>
In-Reply-To: <315908@nixpkgs.nixlore.dev>
References: <315908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315908#issuecomment-2159153845
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had problems setting this as it still tried to set up the legacy blob storage (as its defined in the module like that) and also the preStart does not work correctly in such cases.

I would have expected something like that 
```nix
    useLegacyStorage = mkOption {
      type = types.bool;
      description = ''
        Defines if the legacy storage should be used instead rocksdb
      '';
      default = versionOlder config.system.stateVersion "24.11";
    };
```

Which would to basically the same, but one could override that externally, in case one knows better, thats the reason why i am asking, if there was a specific reason not to use an option for that.

Is there a way to prevent the modules setting of the legacy storage with your code that i dont see atm?

sorry if the question is dump, but i am struggling with migrating from 0.7.x to 0.8.1 with the module, thats why i am asking. I am currently trying in using a custom version of the module, that changes the stuff i am mentioning.
