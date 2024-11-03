From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lib: add option parameter for default value priority
Date: Sun, 03 Nov 2024 11:57:42 +0000
Message-ID: <296979.r2411834092@nixpkgs.nixlore.dev>
In-Reply-To: <296979@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979#pullrequestreview-2411834092
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks pretty good from a computational perspective, but this does create a problem with the meaning of the word "default" now, ambiguously referring to
1. certain priorities
2. a preset value having some declared priority that's not necessarily a "default" priority

We can handle a bit of ambiguity, but the possibility of having "a default that isn't a default" does kind of make it cross out of the grey area.

Ideally we'd rename `mkOption { default, defaultText }` to something like `mkOption { preset, presetText }` (and `presetPriority`). That'd be a huge migration, and canonicalizing the option declarations will have a measurable performance cost during such a migration.
Nonetheless, I do believe most modules are yet to be written...
We've managed the markdown migration pretty well, and this is a simpler syntax change with fewer steps (nothing analogous to _remove `mdDoc`_).

It's a heavy decision, but one or two such choices make the difference between devolving into a weird legacy system or something that's actually nice to use.

I think the migration path would be
1. now
 - add `preset` and `presetText` as alternatives
 - add `presetPriority`
 - set `default` and `defaultText` in `evalOptionValue` for compatibility with code that reads those values
2. after a release cycle
  - warn when any `default*` attributes is set, in `mkOption`
  - warn when `default*` is used, in `evalOptionValue`
3. after another release cycle
  - remove `default*`.

@Atemu deep apologies for the scope increase.
@infinisil am I going insane?
