From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.mkOptions: allow arbitrary option metadata
Date: Wed, 11 Sep 2024 15:57:54 +0000
Message-ID: <341199.c2344062212@nixpkgs.nixlore.dev>
In-Reply-To: <341199@nixpkgs.nixlore.dev>
References: <341199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341199#issuecomment-2344062212
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought of some freeform `meta`. As you mentioned in the issue, options cannot accept other labels as you called them. typechecking meta is also not done as of today. The only `check` is the restriction of the arguments passed to mkOption.

I'm not sure what would happen in 

`checkOptionMeta = config: name: value: if config?_module.metaTypes.${name} then ... else throw ...;`

In the first `...` you would check the type of each value?

In the `else` you wouldn't `throw` because every other attribute is freeform? Or would you want the user to define the remaining meta types? (type augmentation `{ internalTypes } & { userDefinedExtension }` which means we should never enter the else)
