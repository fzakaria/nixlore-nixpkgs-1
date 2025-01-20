From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Mon, 20 Jan 2025 18:32:01 +0000
Message-ID: <372170.c2603045252@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2603045252
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proof of concept uses an option tree that starts with the name of the software, so you'd have options in a service like
- `nginx.configFile`
- `nginx.settings`

We could pick a fixed prefix instead, e.g. `app` => `app.settings`, `app.configFile`.
It would still be free-form below `app`, so not immediately suitable for generic code, but at least it doesn't spoil the namespace with an unbounded set of names that might impede supervisor integrations.



> (like a recommended way of integrating with [NixOS/rfcs#42](https://github.com/NixOS/rfcs/pull/42) for example)?

42 is great in many contexts, so definitely worth a mention. As for integrating, if we go with `app`, then `app.settings` would make for a good default place to put them, certainly if the service has a single config file or a clear "main" config file.
