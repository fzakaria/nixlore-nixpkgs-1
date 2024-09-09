From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkPythonEditablePackage: init
Date: Mon, 09 Sep 2024 03:17:47 +0000
Message-ID: <339228.c2337031707@nixpkgs.nixlore.dev>
In-Reply-To: <339228@nixpkgs.nixlore.dev>
References: <339228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339228#issuecomment-2337031707
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the primary concern the handling of src?

That's one of the main two concerns, but also handling of `editableRoot`. It's very appealing to go for `editableRoot = ./.` or something similar, which will end up pointing to a store path, and not your editable location.

By making it a hook it's not possible to enforce the type of `editableRoot` at eval time.
We could of course capture this at build time and error out there instead, but I find the user experience of that terrible compared to erroring out at eval time.

> I'm leaning towards having a simple function since it's for external use.

I think this is really the core of it. This is a development helper, not a composable builder.
