From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Sat, 21 Jun 2025 22:50:42 +0000
Message-ID: <417916.rc2160173391@nixpkgs.nixlore.dev>
In-Reply-To: <417916.rc2155189684@nixpkgs.nixlore.dev>
References: <417916@nixpkgs.nixlore.dev> <417916.rc2155189684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916#discussion_r2160173391
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -222,6 +222,7 @@ jobs:
>                        '12.approvals: 2': approvals.size == 2,
>                        '12.approvals: 3+': approvals.size >= 3,
>                        '12.approved-by: package-maintainer': Array.from(maintainers).some(m => approvals.has(m)),
> +                      '12. first-time contribution': pull_request.author_association == 'FIRST_TIME_CONTRIBUTOR',

This seems to be the best documentation of the enum: https://docs.github.com/en/graphql/reference/enums#commentauthorassociation

That's elaborated on in this blog: https://michaelheap.com/github-actions-check-permission/

Also, here's the REST API response schema:

JSON Schema
```json
"author_association": {
  "title": "author_association",
  "type": "string",
  "description": "How the author is associated with the repository.",
  "enum": [
    "COLLABORATOR",
    "CONTRIBUTOR",
    "FIRST_TIMER",
    "FIRST_TIME_CONTRIBUTOR",
    "MANNEQUIN",
    "MEMBER",
    "NONE",
    "OWNER"
  ],
  "examples": [
    "OWNER"
  ]
}
```
I found an [old discussion](https://github.com/orgs/community/discussions/78038#discussioncomment-7831863), not sure if it's still relevant. It has reports that first-time contributions sometimes show up as `NONE`, despite that seemingly being better represented as `FIRST_TIME_CONTRIBUTOR`.

---

Hopefully, we can do something like this:
```js
[ 'NONE', 'FIRST_TIMER', 'FIRST_TIME_CONTRIBUTOR' ].includes(pull_request.author_association)
```
Or else:
```js
!([ 'OWNER', 'MEMBER', 'COLLABORATOR', 'CONTRIBUTOR' ].includes(pull_request.author_association))
```
