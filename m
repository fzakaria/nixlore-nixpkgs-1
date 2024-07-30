From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Tue, 30 Jul 2024 20:45:43 +0000
Message-ID: <318226.c2259178307@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2259178307
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A long time ago it was recommended to me "avoid propagated*" in a Python package.

Not exactly on-topic, but pythonXPackages now use pyproject.toml-style `build-system` and `dependencies` attributes, the latter temporarily mapped into `propagatedBuildInputs` but will be hopefully later replaced with the retained/`python3.withPackages`-time composition on the evaluation side, which should reduce # of rebuilds and allow better conflict handling
