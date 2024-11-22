From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: Minor fixes, ensure the correct commit is checked out
Date: Fri, 22 Nov 2024 01:56:01 +0000
Message-ID: <357965.c2492713058@nixpkgs.nixlore.dev>
In-Reply-To: <357965@nixpkgs.nixlore.dev>
References: <357965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357965#issuecomment-2492713058
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually [actionlint](https://github.com/rhysd/actionlint) found this:

```
.github/workflows/eval.yml:118:20: property "attrs" is not defined in object type {outpaths: {outputs: {}; result: string}} [expression]
    |
118 |           ref: ${{ needs.attrs.outputs.mergedSha }}
    |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```

But i was not quite familiar with cross job variable passing, and ignored it.

Maybe we can add an actionlint workflow?
