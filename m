From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Fri, 06 Jun 2025 11:29:09 +0000
Message-ID: <400194.r2904645700@nixpkgs.nixlore.dev>
In-Reply-To: <400194@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#pullrequestreview-2904645700
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this PR on a staging server and it works fine. One thing I forgot to mention earlier, we might want to set a default for [rawHomeserverUrl](https://github.com/the-draupnir-project/Draupnir/blob/v2.3.1/config/default.yaml#L7) ~~or expose it via `settings` as well~~ - we already expose it via `settings`.
The `settings.web` functionality depends on it being correctly set and [it defaults](https://github.com/the-draupnir-project/Draupnir/blob/v2.3.1/src/config.ts#L189) to `http://localhost:8008`, which does not work with e.g. synapse workers.
Maybe just default it to the same value as `homeserverUrl` and mention it?
