From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: versionCheckHook: doesn't work on xnec2c
Date: Wed, 12 Feb 2025 09:28:18 +0000
Message-ID: <381406.c2653113872@nixpkgs.nixlore.dev>
In-Reply-To: <381406@nixpkgs.nixlore.dev>
References: <381406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381406#issuecomment-2653113872
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`versionCheckHook` doesn't fit every package - it doesn't surprise me that some programs are not programmed to not import any GUI libraries before checking if the `--version` CLI argument exists. I'd recommend to you to try to use [`passthru.tests.version`](https://nixos.org/manual/nixpkgs/unstable/#var-passthru-tests-packages) for that, or set `dontVersionCheck` and do something more sophisticated if you really want the advantages of this hook over the `passthru.tests.version` approach. Eitherway, I'm not sure if it'd be easy, but for sure it'd be possible with `passthru.tests.version`.

I wonder whether would you say the documentation could have been more helpful in order to understand what I explained above. If not, perhaps I'll close this issue..
