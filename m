From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Yuzu: create multiplayer service module
Date: Wed, 28 Feb 2024 18:09:15 +0000
Message-ID: <280731.c1969559140@nixpkgs.nixlore.dev>
In-Reply-To: <280731@nixpkgs.nixlore.dev>
References: <280731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280731#issuecomment-1969559140
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think I remember the main reason why I dropped `Environment` and `EnvironmentFile`.

It made it extremely inconveniant to inspect/debug the service.

Before this change, when something went wrong with the service, it was very cubbersome to launch the service manually from the command line.
One had to grep the generated system unit, source all `Environment` variables one by one, source the `EnvironmentFile` and then start the `ExecStart` script.
I guess for some configs it's ok when the `Environment*` vars are just here to add some optional configuration, but for this project they are mandatory and numerous.

Dropping `Environment*` and moving the vars in to the script made it easy to grep the `ExecStart` and launch it manually. Everything about how the program is launched is self contained in the script.

I think it's useful but I don't have hard feelings and I can revert this.
