From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add TLS ALPN challenge
Date: Mon, 28 Oct 2024 23:35:13 +0000
Message-ID: <340136.c2442869704@nixpkgs.nixlore.dev>
In-Reply-To: <340136@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136#issuecomment-2442869704
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is by definition what `Before` and `After` do in the context of `Type=oneshot` services.

That'd be news to me. AFAIK `Before` and `After` only concern the order in which services are started if they're started at the same time (i.e. to reach some target), not what happens when the services are already running. The only point where they become relevant again is when both services are stopped simultaneously where the reverse order is applied.

What we need here is a method to pause a service after it has started until a certain unit has finished. `Conflicts` + `OnFailure`/`OnSuccess` is a hack to achieve this and inherently has race conditions but it affects the service while it is running.
