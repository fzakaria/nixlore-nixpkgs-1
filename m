From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.addMetaAttrs: use overrideAttrs when available
Date: Wed, 27 Aug 2025 21:29:55 +0000
Message-ID: <423615.c3229797880@nixpkgs.nixlore.dev>
In-Reply-To: <423615@nixpkgs.nixlore.dev>
References: <423615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423615#issuecomment-3229797880
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I like that the changed package count is >0, and that it went up from July.

Here's the link to the specifics.

https://github.com/NixOS/nixpkgs/actions/runs/17278235558/attempts/1#summary-49040691560

### `attic-server`

The environments do not match: 

```diff
- NIX_MAIN_PROGRAM=attic
+ NIX_MAIN_PROGRAM=atticd
```

### `dejavu_fontsEnv`

The environments do not match:

```diff 
    pkgs=''
- [{"paths":["/nix/store/jm20pdjzh3fg070nfnlw59hbyapf0l60-dejavu-fonts-2.37"],"priority":5}]
+ [{"paths":["/nix/store/jm20pdjzh3fg070nfnlw59hbyapf0l60-dejavu-fonts-2.37"],"priority":10}]
''
```

### `dig`

The environments do not match:

```diff
+ NIX_MAIN_PROGRAM=dig
```

### `envision`

Huge diff, concerning, haven't looked at the derivation.

### `nixos-install-tools`

Rebuilt because there's a different lib path. This one is OK.

### `nixpkgs-manual`

Rebuilt because there's a different lib path. This one is OK.

### `pihole`

Rebuilt because `dig`.

### `pihole-web`

Rebuilt because `dig`

### `tests.nixos-functions.nixos-test`

Rebuilt because there's a different lib path. This one is OK.

### `vlagent`

The environments do not match:

```diff
- NIX_MAIN_PROGRAM=victoria-logs
+ NIX_MAIN_PROGRAM=vlagent
```

### `vmagent`

The environments do not match:

```diff
- NIX_MAIN_PROGRAM=victoria-metrics
+ NIX_MAIN_PROGRAM=vmagent
```
