From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing: readd settings.device.<name>.introducer option
Date: Sat, 21 Oct 2023 06:56:10 +0000
Message-ID: <262191.c1773697586@nixpkgs.nixlore.dev>
In-Reply-To: <262191@nixpkgs.nixlore.dev>
References: <262191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262191#issuecomment-1773697586
X-GitHub-Login: WillPower3309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello @WillPower3309, welcome to nixpkgs!
>
> #226088 references a very notable RFC, named [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md). The essence of what this RFC is saying, is that we're going to have a hard time maintaining copies of the config schema of every single service out there. The better alternative is to use something known as [freeform modules](https://nixos.org/manual/nixos/stable/#sec-freeform-modules). You can declare an option (usually called `settings`, as specified in the RFC) with a type of `pkgs.formats.<type>` (e.g yaml, json, ini, etc.). Inside this option, you'd declare only the most important options (like hostname, port, or anything you deem a setting that most users would want to change), and let everything else be dynamic and undeclared. It will be up to the user to go look at the upstream documentation, to figure out what options are available.
>
> This option *should* still be working fine, it's just not declared anymore, as it was probably deemed not important enough. I might be wrong about the last part though, and they just forgot it in the process :sweat_smile:. If it does not work or causes errors, you can disregard this comment completely.

I see! Thanks for the context there. In the case of the syncthing module, the settings are set via the syncthing API which then writes to a config.xml. Would setting the values for that file as you described overwrite that file? If so, the rfc would be incompatible with how we use the module
