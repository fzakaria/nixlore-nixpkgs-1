From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 29 Nov 2024 14:37:44 +0000
Message-ID: <332699.c2507942078@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#issuecomment-2507942078
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @eljamm can any of these tests be addded as a passthru.tests to one of the taler packages? Or are they E2E tests and therefore touch on several components?

In my opinion, separate component tests don't mean much right now. For example, we can make a test where we set up the exchange, but that won't tell us that it works correctly. For that, we need the other components, and that's what the basic test basically does.

That said, we can add the basic test to each package's `passthru.tests`, which will tell us when the workflow breaks (on major API changes, for example). Don't know if there is something better we can do at the moment.
