From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: fix shell error when privateUsers=no
Date: Sat, 05 Apr 2025 01:26:44 +0000
Message-ID: <387773.c2780115435@nixpkgs.nixlore.dev>
In-Reply-To: <387773@nixpkgs.nixlore.dev>
References: <387773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387773#issuecomment-2780115435
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this problem too, and I am not sure how the fix proposed here can can work:

- I don't think you can use the `=~` operator outside a bash conditional expression, i.e. you have to put the test expression between double brackets `[[…]]`;
- The bash manual says the patterns must not be quoted unless you want it to be matched literally.

```bash
$ TEST=1234
$ [ "$TEST" =~ ^[[:digit:]]+ ] ; echo $?
bash: [: =~: binary operator expected
2
$ [[ "$TEST" =~ '^[[:digit:]]+' ]] ; echo $?
1
$ [[ "$TEST" =~ ^[[:digit:]]+ ]] ; echo $?
0
$ 
```

We could be using a `case` statement:

```bash
case "$PRIVATE_USERS" in
  ?*) extraFlags+=("--private-users=$PRIVATE_USERS");;& # & evals next case
  # when user namespacing is enabled, we use `idmap` mount option so that
  # bind mounts under /nix get proper owner (and not nobody/nogroup).
  "pick" | [1-9]*) NIX_BIND_OPT=":idmap";;
esac
```

It's nice and short, but I don't like:

- using `;;&` which seems a little too exotic;
- `[1-9]*` would not match `0123` which seems incorrect.

We could go all in with `[[…]]`:

```bash
if [ -n "$PRIVATE_USERS" ]; then
  extraFlags+=("--private-users=$PRIVATE_USERS")
  if [[
    "$PRIVATE_USERS" = "pick"
    || ("$PRIVATE_USERS" =~ ^[[:digit:]]+$ && "$PRIVATE_USERS" -gt 0)
  ]]; then
    # when user namespacing is enabled, we use `idmap` mount option so that
    # bind mounts under /nix get proper owner (and not nobody/nogroup).
    NIX_BIND_OPT=":idmap"
  fi
fi
```

I am proposing that in #396174.

See also https://www.gnu.org/software/bash/manual/html_node/Conditional-Constructs.html#index-_005b_005b
