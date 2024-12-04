From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: init get-merge-commit workflow
Date: Wed, 04 Dec 2024 19:36:41 +0000
Message-ID: <361494.rc1870176518@nixpkgs.nixlore.dev>
In-Reply-To: <361494.rc1870151271@nixpkgs.nixlore.dev>
References: <361494@nixpkgs.nixlore.dev> <361494.rc1870151271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361494#discussion_r1870176518
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/get-merge-commit.yml b/.github/workflows/get-merge-commit.yml
> @@ -0,0 +1,40 @@
> [...]
> +    - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
> +      with:
> +        path: base
> +        sparse-checkout: ci
> +    - name: Check if the PR can be merged and get the test merge commit
> +      id: merged
> +      env:
> +        GH_TOKEN: ${{ github.token }}

Decided to go with:

```yaml
# We need a token to query the API, but it doesn't need any special permissions
permissions: {}
```
