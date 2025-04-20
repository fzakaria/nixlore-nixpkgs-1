From: "plietar" <plietar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `writeShellApplication` does not quote `runtimeEnv` strings, triggering SC2209
Date: Sun, 20 Apr 2025 21:16:02 +0000
Message-ID: <367288.c2817343518@nixpkgs.nixlore.dev>
In-Reply-To: <367288@nixpkgs.nixlore.dev>
References: <367288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367288#issuecomment-2817343518
X-GitHub-Login: plietar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into a similar situation in a case, albeit with a different shell check code, where the environment variable value contains a dollar sign:
```nix
runtimeEnv.TEST_VAR = "$abc";
```

```
> TEST_VAR='$abc'
>          ^----^ SC2016 (info): Expressions don't expand in single quotes, use double quotes for that.
```

Disabling those checks (SC2209, SC2016, maybe others) for the `toShellVar` lines seems like the best option. Changing the quoting behaviour wouldn't fix the SC2016 usecase.

EDIT: some more checks that I've hit, SC2089 and SC2090, from using `runtimeEnv.TEST_VAR = "\"";`
