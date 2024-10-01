From: "boldikoller" <boldikoller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Tue, 01 Oct 2024 10:27:41 +0000
Message-ID: <344225.c2385413208@nixpkgs.nixlore.dev>
In-Reply-To: <344225@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#issuecomment-2385413208
X-GitHub-Login: boldikoller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @boldikoller I wonder why we should define strictDeps.

I am sorry, I must be misunderstanding something. I previously understood `strictDeps` turned on as a setting to tell Nix to separate `buildInputs` from `nativeBuildInputs`. So that `nativeBuildInputs` are not also runtime dependencies (although the `nativeBuildInputs` not used at runtime would end up being stripped out either way). Is that incorrect?

Also, is `strictDeps` only read by the builder script from the environment variables? And not at all used on the Nix language side? If that is the case, then I can understand why to instead use `env.strictDeps`. However, I could find no documentation about whether that is the case or not. Excuse me if that is on me.

Edit: If this is the case, then I must be doing something wrong, because it does not even build with `env.strictDeps = true` with the error of "The `env` attribute set cannot contain any attributes passed to derivation.".
