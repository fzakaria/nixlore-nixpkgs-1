From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Sun, 04 Feb 2024 17:02:59 +0000
Message-ID: <286172.c1925835778@nixpkgs.nixlore.dev>
In-Reply-To: <286172@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#issuecomment-1925835778
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I initially had the mode as nullOr str, but os.chmod complained about that. So that's when I made it nullOr int. Not sure how to represent file permissions properly in NixOS modules.

Because it had quotes in the final config and was thus interpreted as a string? Would kinda suck though if that got propagated all the way down to the chmod call.

How about `types.coercedTo` or something like this instead? Apparently YAML also accepts `0X` as base8, perhaps we can make use of that somehow.

>  Apparently, Synapse interprets the mode as octal even if it's a (decimal) integer, so we would need to serialize this as mode: 0o660 or something similar in the generated yaml file.

I don't really understand where this happens though, I skimmed a bit through the code of synapse and twisted and to me it seems that no more conversion hacks are done, so apparently a correct representation is assumed.

Anyways, I think it's wrong that we even have to care and I think it's a bad idea to use a base10 integer when we need a base8 one. I think that a string with coercion (and a very strict regex check) is a better option here.
