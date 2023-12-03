From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beamPackages.mixRelease: deterministic erlang builds
Date: Sun, 03 Dec 2023 20:49:43 +0000
Message-ID: <271288.c1837595993@nixpkgs.nixlore.dev>
In-Reply-To: <271288@nixpkgs.nixlore.dev>
References: <271288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271288#issuecomment-1837595993
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a heads up to at least one maintainer from each of the following packages that use either `mixRelease` or `buildMix`. The full context of the description of this PR is useful, but in short, I want you to know that both `mixRelease` and `buildMix` will have a new `erlangDeterministicBuilds` option which will default to `true`. When true, the `ERL_COMPILER_OPTIONS` environment variable will contain "`deterministic`" which will cause the Erlang compiler to produce partial paths in debug statements instead of full paths. It also has other less explicit effects to ensure two builds of the same package at the same changeset will always be the same (i.e. "deterministic").

Hopefully this does not have a negative impact on any existing Nixpkgs projects, but please let me know if you foresee any problems with building or running your packages as a result. Any testing of this new feature against projects you maintain is greatly appreciated, but I realize that's a lot to ask depending on what else you have going on.

`plausible` / @softinio  [**mixRelease**]
`livebook` / @Munksgaard [**mixRelease**]
`akkoma` / @illdefined [**mixRelease**, **buildMix**]
`pleroma` / @picnoir [**mixRelease**, **buildMix**]
`mobilizon` / @minijackson [**mixRelease**, **buildMix**]
`elixir-ls` / @ankhers [**mixRelease**]
