From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asahi-fwextract: init at 0.7.9
Date: Thu, 03 Jul 2025 18:56:12 +0000
Message-ID: <420893.c3033288189@nixpkgs.nixlore.dev>
In-Reply-To: <420893@nixpkgs.nixlore.dev>
References: <420893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420893#issuecomment-3033288189
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebasing on top of master, this happens:

```
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/user/Projects/Forge/nixpkgs/lib/customisation.nix:306:7:
          305|     if missingArgs == { } then
          306|       makeOverridable f allArgs
             |       ^
          307|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at /home/user/Projects/Forge/nixpkgs/lib/customisation.nix:173:7:
          172|       in
          173|       if isAttrs result then
             |       ^
          174|         result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: asahi-fwextract-0.7.8 does not configure a `format`. To build with setuptools as before, set `pyproject = true` and `build-system = [ setuptools ]`.`

Compilation exited abnormally with code 1 at Thu Jul  3 14:55:12, duration 0.21 s
```

Occurs with my patch as well as `asahi-fwextract` in nixos-apple-silicon

Also the output looks like this now

```shellsession
.
└── nix-support
    └── propagated-build-inputs
```

It looks like we may not be able to use the `buildPythonApplication` builder as it is currently.
