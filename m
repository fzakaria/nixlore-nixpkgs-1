From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livebook: Use `mix release` to build instead of escript
Date: Wed, 24 Jan 2024 12:37:11 +0000
Message-ID: <283447.c1908042910@nixpkgs.nixlore.dev>
In-Reply-To: <283447@nixpkgs.nixlore.dev>
References: <283447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283447#issuecomment-1908042910
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I'm trying to run this locally, but I'm seeing errors when pulling in dependencies (i.e. when evaluating a notebook with dependencies that need to be downloaded and compiled):

```
$ LIVEBOOK_PORT=8082 LIVEBOOK_IFRAME_PORT=8083 result/bin/livebook start
```

![image](https://github.com/NixOS/nixpkgs/assets/2588/d581bf66-901a-4b6d-9e26-c42dda68124f)

We used to add Elixir to the PATH through `wrapProgram` and we also added some Rebar3 path.  It looks like we need to add those to the service now.
