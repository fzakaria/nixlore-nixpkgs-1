From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgraph-cli: init a 1.9.0
Date: Sat, 25 May 2024 15:47:51 +0000
Message-ID: <314619.c2131313596@nixpkgs.nixlore.dev>
In-Reply-To: <314619@nixpkgs.nixlore.dev>
References: <314619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314619#issuecomment-2131313596
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found it to be missing `libsecret` dependency, added it as `runtimeDeps`.

For future reference:
1. I have encountered exactly this error https://github.com/microsoftgraph/msgraph-cli/issues/248
2. I have noticed I'm not using `gnome-keyring` directly, but `KeePassXC` instead so I stumbled upon https://github.com/microsoftgraph/msgraph-cli/issues/76
3. After messing with the `mgc` CLI I have stumbled upon `--debug` flag
4. `mgc login --debug` printed the whole stacktrace and debug info, which informed me it failed to find `libsecret.XXX.so`
5. I have added `libsecret` to `runtimeDeps`
6. I have logged in succesfully
7. It had persisted the data successfully in `KeePassXC` as a `MicrosoftGraph.nocae` entry
