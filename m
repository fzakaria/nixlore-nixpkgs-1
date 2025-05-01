From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.peek-nvim: build JS
Date: Thu, 01 May 2025 17:06:23 +0000
Message-ID: <403252.c2845266469@nixpkgs.nixlore.dev>
In-Reply-To: <403252@nixpkgs.nixlore.dev>
References: <403252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403252#issuecomment-2845266469
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking upstream, it seems the package is described by [`deno.json`](https://github.com/toppair/peek.nvim/blob/master/deno.json). Looking at [deno's docs](https://docs.deno.com/runtime/fundamentals/configuration/#dependencies), deps are listed in the `"imports"` object:

```json
"imports": {
  "node:punycode": "https://deno.land/x/punycode/punycode.js"
},
```

[Elsewhere in deno's docs](https://docs.deno.com/runtime/fundamentals/configuration/#lockfile), it is mentioned that dependency locks are configured by the `"lock"` object of `deno.json`; which upstream leaves undefined. The docs mention the default lockfile is `./deno.lock`, however this isn't tracked in upstream's git repo. Therefore I believe we'll need to generate and track our own `deno.lock` in nixpkgs (or request that upstream start locking their dependencies).

---

I was hoping something relevant would be in https://nixos.org/manual/nixpkgs/unstable/#language-javascript, however I can't see any mention of `deno`.

Searching nixpkgs's github for `"deno.lock"` reveals no code matches, no matching issues, and only one relevant PR: https://github.com/NixOS/nixpkgs/pull/326003. That PR is a (slightly stale) draft for implementing a `buildDenoApplication` function. Maybe there are some interesting ideas in its implementation or review feedback?

EDIT: another related PR: https://github.com/NixOS/nixpkgs/pull/358252
