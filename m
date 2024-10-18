From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.mkOptions: allow arbitrary option metadata
Date: Fri, 18 Oct 2024 11:44:32 +0000
Message-ID: <341199.c2422279423@nixpkgs.nixlore.dev>
In-Reply-To: <341199@nixpkgs.nixlore.dev>
References: <341199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341199#issuecomment-2422279423
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Either `meta` could be free-form, or it could be checked by "declarations" in, say, `_module.optionMeta`. That would **allow anyone to declare new `meta` fields**, without centralizing them in Nixpkgs.
> _https://github.com/NixOS/nixpkgs/issues/305741#issuecomment-2402837720 (emphasis mine)_

Sounds like we're all on the same page :slightly_smiling_face: 

I hadn't considered a `_module.optionMeta` option, but it sounds like a good way to configure an extensible non-freeform (indirectly freeform?) `meta` attrset :grinning: 

If that is the eventual goal, perhaps it'd be best to have it in place from the start, to avoid any downstream users extending `meta` without it and later running into breaking changes when it is introduced.
