From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Tue, 22 Apr 2025 15:04:24 +0000
Message-ID: <262427.c2821634292@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#issuecomment-2821634292
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I took a stab at making changes per the review comments!

- I made the user/group configurable in the service configuration.  I used your cross-seed configuration setup as a model for this.  I didn't switch to `DynamicUser`, because as far as I can tell, it wouldn't be able to use `sudo` for the restart operations.
- I switched to using `StateDirectory`, so that i don't need `createHome` in the user
- Removed usage of `rec` and swapped `ref` for `tag` in the packages.
- I added a note in the release notes.
- I didn't add advertiser packages, as the advertiser option was optional, and was removed in favor of the `freeFormType `submodule type.
- Replaced `mkdir/chmod/chgrp` with `install`.
- I wasn't sure where to put the example config comment.  I didn't think it belonged on the `bridge` option, nor perhaps even the `settings` option, as the example is for the root config level.  Is there a better place to put it?
- I replaced all of the service's json setting config options with `settings` and `uiSettings` fields that use the json `freeFormType` as requested.  I wasn't able to combine them into one singular `settings`, due to how homebridge's json config works.  The `platforms` field is an array of custom objects, and it seems the only requirements is that they have a `name` and `platform` field, and that they need to be unique by their `platform` field.  But, the rest of their fields are custom to the platform plugin.

For example:
```json
{
	...,
	"platforms": [
		{
            "homebridgePackagePath": "/nix/store/85bvy5zm575pan6787f0m0lwahchcsxb-homebridge-1.9.0/lib/node_modules/homebridge",
            "log": {
                "method": "systemd",
                "service": "homebridge"
            },
            "name": "Config",
            "platform": "config",
            "port": 8581,
            "restart": "sudo -n systemctl restart homebridge homebridge-config-ui-x",
            "standalone": true,
            "sudo": false,
            "tempUnits": "f"
        },
        {
            "controllers": [],
            "name": "UniFi Protect",
            "platform": "UniFi Protect"
        },        
    ],
	...
}
```

I need to ensure that the `config` platform exists and is configured correctly, while also allowing for other platforms.  It was easier to define `uiSettings` separately, and merge it into the `platforms` array afterwards.  This perhaps even makes logical sense, since homebridge and it's UI are run as separate services here.  But in any case, this did remove all the optional parameters, and the merge filter is much smaller.

I think potentially the only remaining things are:
- Figure out if there is a better place for the example config comment
- Write some nixos tests.
