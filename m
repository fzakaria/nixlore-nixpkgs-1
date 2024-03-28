From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 13:58:22 +0000
Message-ID: <296679.c2025253576@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2025253576
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Apologies if this came out rant-y, certainly wasn't intentional.

Payas Relekar ***@***.***> writes:

> Casey Link ***@***.***> writes:
>
>> There's plenty of examples in `nixos/modules/*` of similiar type services
>> (just grep for "-init.service" or "init-.*.service"), so I think this is a
>> well established convention.

If you don't mind entertaining me for bit longer, I'm not convinced it
is a good convention, or that we don't have a better alternative for our
situation.

> Yes, but I'd rather the user be made aware of these than have them
> hidden away. The list of envvars in module test are the bare minimum it
> takes for the services to start. How about, instead of taking the
> visibility of everything away, we set the envvars to null, and either
> warn or better, error out if the service is enabled without also setting
> these envvars?

See `services.garage` where the user is forced to pick a package,
we can do something similar for envvars.

>> 1. All the options that the user can specify with `cfg.settings` override
>> whatever `ocis init` creates in the config file.. so one can still
>> declaratively manage the config with nixos (win!)

Yes, but the user does not know what they need to override unless they
dig into documentation of every single service.

>>     ```
>>     services.ocis = {
>>         enable = true;
>>         settings = {
>>           OCIS_INSECURE = "true";
>>         };
>>     };
>>
>>     ```
>>
>>     ... you get a working ocis >

I gave this more thought. A no-frill config that brings everything up is
indeed nice, but I still want to be aware of the full picture and get agency via
NixOS module doc+options, and I don't want to /have to/ dig through
service docs to get started.

How about this?

- We have envvars set to null and error out if they are not set

- We provide a non-standard nixos module options:
  - `services.ocis.auto-generate-secrets` : generate passowrds and jwt_token etc
  - `services.ocis.insecure` : set TLS and *_INSECURE vars to "true"

The semantics of these options can be changed, including whether to have
separate options or combine them.

The idea is,

- User knows what they are getting into. Module option docstring can
  explain which command it runs, what output it generates and where to
  find it.

- User has to explicitly opt into choosing this, and the module can be
  configured to make it exclusive with `serviecs.ocis.settings`. Again,
  this choice is up for further discussion, but I think that promotes
  good balance between secure defaults and user agency.

Just a scratch, perhaps we can explore this more?
--
