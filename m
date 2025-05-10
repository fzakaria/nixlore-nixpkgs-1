From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: improve local peer authentication with default map
Date: Sat, 10 May 2025 08:30:24 +0000
Message-ID: <404315.c2868631099@nixpkgs.nixlore.dev>
In-Reply-To: <404315@nixpkgs.nixlore.dev>
References: <404315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404315#issuecomment-2868631099
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does that mean that _every_ module has to do this? Because, right now local unix auth with is failing for everything except postgres and this definitely has a pretty large fallout.

Ah, no, I made a mistake there. The default pg_hba rules need to look like this:

```
local all postgres peer map=postgres
local all all peer
```

So essentially, the old behavior is still there when you don't use a map. But every module that creates their own role has the option of creating their own map for that role. And since the postgresql module creates/manages the postgres role, it does provide the postgres map.
