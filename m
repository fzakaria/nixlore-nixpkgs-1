From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/navidrome: error: attribute 'Port' missing
Date: Sat, 18 May 2024 22:44:36 +0000
Message-ID: <312749.c2119021222@nixpkgs.nixlore.dev>
In-Reply-To: <312749@nixpkgs.nixlore.dev>
References: <312749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312749#issuecomment-2119021222
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Evaluation failure when setting services.navidrome.settings.* and services.navidrome.openfirewall = true.

the Issue here is the `settings.port` option being null, you can use these options together if `settings.port` is supplied. if you encountered a different eval failure to this please attach it.

> Moreover setting any services.navidrome.settings.* will "remove" the default values for services.navidrome.settings.Address and services.navidrome.settings.Port

Yes this is because those options values are supplied as apart of one default of `.settings.*` as a whole, I am not aware of a nice way to give them a default independent of the rest of the settings being set or not.

would giving this port value a catch for being null be an alright solution?
e.g.. if `cfg.settings.Port` is not set, then use the upstream default ( of 4533 I believe )

I don't really want to separate out these values from the .`settings.` option so this wont address the removal of default values when setting them yourself to something different, I think this is expected *enough* behavior.

I think fixing this eval failure condition with simply supplying the default port where `.settings.port` isn't supplied is reasonable enough, as anyone who wasnt going to set that in the first place is unlikely to care if its the same value in function either way.

In fact i may just remove the `settings.` default entirely and simply handle the case of no supplied `.settings.` value by assuming the default port (of 4533 ) in the openFirewall rule.

I'll PR these changes once I get the time
