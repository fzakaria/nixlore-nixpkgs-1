From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Workflow "Labels" fails with NPE
Date: Tue, 17 Jun 2025 19:49:06 +0000
Message-ID: <417627.c2981641819@nixpkgs.nixlore.dev>
In-Reply-To: <417627@nixpkgs.nixlore.dev>
References: <417627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417627#issuecomment-2981641819
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `TypeError: Cannot read properties of null (reading 'id')`

I'm dumb...

---

Sounds like this line: https://github.com/NixOS/nixpkgs/blob/3c41bceaba90bdd86f8178d39e027f0df19cf4e3/.github/workflows/eval.yml#L115

and `.data.workflow_runs[0]` was somehow null?

EDIT: although then we'd expect to see `"Could not find an eval.yml workflow run for ${targetSha}"`
EDIT2: Oh, I'm looking at the wrong workflow file! The run links to `eval.yml` because `labels.yml` was triggered by `workflow_call`

---

In `labels.yml`, we have these lines reading `id` properties:

The first already has a null check: https://github.com/NixOS/nixpkgs/blob/3c41bceaba90bdd86f8178d39e027f0df19cf4e3/.github/workflows/labels.yml#L156

This one does not: https://github.com/NixOS/nixpkgs/blob/3c41bceaba90bdd86f8178d39e027f0df19cf4e3/.github/workflows/labels.yml#L178

Neither does this: https://github.com/NixOS/nixpkgs/blob/3c41bceaba90bdd86f8178d39e027f0df19cf4e3/.github/workflows/labels.yml#L204
