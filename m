From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: improve mismatching class error mesage
Date: Wed, 29 Jan 2025 10:58:46 +0000
Message-ID: <377345.c2621314581@nixpkgs.nixlore.dev>
In-Reply-To: <377345@nixpkgs.nixlore.dev>
References: <377345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377345#issuecomment-2621314581
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thought: (no action required) characterization testing ("golden testing") would be nice. It makes updating the test easy while improving the coverage/precision.

I had some thoughts about that too. Would be nice if we could have error id's that are decoupled from the message.

Maybe something like

`lib.throwFrom id msg`

id should be unique, thinking of `lib.modules.collectModules.checkModule.missmatchingClass`

Then we can match just the id with the message changing to whatever we need. without any test breaking.

Although we should then have some tests for lib.throwFrom  
and docs/guides for how to create your error id,

Assertions and warnings in nixos are currently without tests too (afaik) but if they had an id we can test those also more easily.
