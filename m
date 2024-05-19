From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/loki: Implement configuration verification
Date: Sun, 19 May 2024 02:13:31 +0000
Message-ID: <311999.c2119065376@nixpkgs.nixlore.dev>
In-Reply-To: <311999@nixpkgs.nixlore.dev>
References: <311999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311999#issuecomment-2119065376
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting!

Taking a second look it's not just `services.loki.extraFlags` that breaks it.
The use of `services.loki.configFile` will error out as well.

`services.loki.configFile` is a string of a path that is not copied to the build sandbox.
It may only exist on the destination host, or only after the action script, etc.

I am tempted to add a conditional to only ever run that config validation/verification step if both `cfg.extraFlags == []`  and `cfg.configFile == null` are `true`.
I can't think of other cases were the validation step would fail.

Not sure if you are asking for a boolean option in `services.loki`.
But I think I would prefer it to have it somewhat "automagical".

Will open a PR with my proposed fix shortly.
