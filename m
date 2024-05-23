From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.13.1 -> 3.13.2
Date: Thu, 23 May 2024 12:29:37 +0000
Message-ID: <313794.c2126988091@nixpkgs.nixlore.dev>
In-Reply-To: <313794@nixpkgs.nixlore.dev>
References: <313794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313794#issuecomment-2126988091
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect that the problem was introduced by [0a5542c](https://github.com/NixOS/nixpkgs/commit/0a5542c766cc14b3a6c841d0f47ab098605776e2), which is intended to enable the use of `ProtectSystem` with confined units.
> 
> I am uncertain why exactly it adds `"confinement/${mkPathSafeName name}"` to the `RuntimeDirectory` list. If I understand correctly, that directory is used as root directory for the confined environment.

@ju1m Am I correct in my assumption that the addition of the path to the `RuntimeDirectory` list is only so that the directory is automatically created on unit startup? If so, do you think there is alternative way to create the directory that doesn’t affect the `RUNTIME_DIRECTORY` environment variable?
