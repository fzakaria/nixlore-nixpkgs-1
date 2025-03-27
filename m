From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: validate at build-time
Date: Thu, 27 Mar 2025 13:19:34 +0000
Message-ID: <377075.c2758019116@nixpkgs.nixlore.dev>
In-Reply-To: <377075@nixpkgs.nixlore.dev>
References: <377075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377075#issuecomment-2758019116
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems indeed incompatible with local validation. How about we add a `validateConfigFile` toggle option (like the nginx module)?

If this breaks everyone passing API tokens with the `environmentFile` option, we definitely need this.
> I suggest we also add an entry to the release notes since this change is not as backwards compatible as I thought (or set `validateConfigFile` to `false` by default, what’s your opinion on this?).

If this is limited to environment variables, we could set `validateConfigFile` to `false` if `environmentFile` is set and default to `true` otherwise. And add a description under `validateConfigFile` explaining why.
