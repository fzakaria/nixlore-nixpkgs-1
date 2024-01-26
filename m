From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emilua: refactor
Date: Fri, 26 Jan 2024 22:08:25 +0000
Message-ID: <283805.rc1468192018@nixpkgs.nixlore.dev>
In-Reply-To: <283805.rc1467614904@nixpkgs.nixlore.dev>
References: <283805@nixpkgs.nixlore.dev> <283805.rc1467614904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283805#discussion_r1468192018
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/setup-hook.sh b/pkgs/development/interpreters/emilua/setup-hook.sh
> @@ -0,0 +1,8 @@
> +addEmiluaLibPath () {
> +    if test -d "$1/lib/emilua-0.6"
> +    then
> +        export EMILUA_PATH="${EMILUA_PATH-}${EMILUA_PATH:+:}$1/lib/emilua-0.6"

> Also, once a new version is released, can't I simply change the script to the new version nomenclature?

There is a lemma we learn when reading [Unix Power Tools](https://www.oreilly.com/library/view/unix-power-tools/0596003307/): computers are made to automate boring tasks.

And updating a version reference by hand is a boring task.

My suggestion is to change this to something like

```suggestion
        export EMILUA_PATH="${EMILUA_PATH-}${EMILUA_PATH:+:}$1/lib/emilua-@version@"
```

and use the `substituteAll` Nixpkgs functionality.

You can find examples of it around Nixpkgs, E.G.  udisks2.
