From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/commits: init from ci/check-cherry-picks
Date: Tue, 15 Jul 2025 16:43:40 +0000
Message-ID: <425449.rc2208011121@nixpkgs.nixlore.dev>
In-Reply-To: <425449.patch.b46cb23251b4@nixpkgs.nixlore.dev>
References: <425449@nixpkgs.nixlore.dev> <425449.patch.b46cb23251b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425449#discussion_r2208011121
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
> @@ -0,0 +1,188 @@
> [...]
> +      let branches
> +      try {
> +        branches = (
> +          await github.request({
> +            // This is an undocumented endpoint to fetch the branches a commit is part of.
> +            // There is no equivalent in neither the REST nor the GraphQL API.
> +            // The endpoint itself is unlikely to go away, because GitHub uses it to display
> +            // the list of branches on the detail page of a commit.

Nifty. Nice reverse engineering.

For posterity, here's what I get with asking about 11787cb5bd08, which is already contained in master:

```
$ curl -s https://github.com/NixOS/nixpkgs/branch_commits/11787cb5bd08 -H "Accept: application/json" | jq
{
  "branches": [
    {
      "branch": "master",
      "prs": [
        {
          "number": 357774,
          "showPrefix": false,
          "repo": {
            "name": "nixpkgs",
            "ownerLogin": "NixOS"
          },
          "globalRelayId": "PR_kwDOAEVQ_M6Cn106"
        }
      ]
    }
  ],
  "tags": [
    "25.11-pre",
    "25.05",
    "25.05-beta"
  ]
}
```

And here's what I get for this PR's commit:

```
curl -s https://github.com/NixOS/nixpkgs/branch_commits/2433050fb7e8130a9b421f09cad2daca19414fe1 -H "Accept: application/json" | jq
{
  "branches": [],
  "tags": []
}
```
