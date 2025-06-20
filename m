From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: clean up
Date: Fri, 20 Jun 2025 17:06:07 +0000
Message-ID: <418218.rc2159391968@nixpkgs.nixlore.dev>
In-Reply-To: <418218.patch.014cdc943725@nixpkgs.nixlore.dev>
References: <418218@nixpkgs.nixlore.dev> <418218.patch.014cdc943725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418218#discussion_r2159391968
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -9,47 +9,43 @@
> [...]
> -    name = "actualbudget-actual-source";
> -    owner = "actualbudget";
> -    repo = "actual";
> -    tag = "v${version}";
> -    hash = "sha256-+6rMfFmqm7HLYMgmiG+DE2bH5WkIZxwTiy2L/CdZYEI=";
> -  };
> +  nodejs = nodejs_22;
> +  yarn-berry = yarn-berry_4.override { inherit nodejs; };

I've tried this because the a nodejs version actually broke this package, but it turns out that `yarn-berry` takes `yarn` as an input which also takes `nodejs` so if we actually want to do this we need to do:
```nix
yarn-berry_4.override {
inherit nodejs;
yarn = yarn.overrride { inherit nodejs;};
}
```
But it feels like this is quite a lot, and not sure it won't break some other overrides or something.
