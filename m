From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] echidna: fix build on aarch64-darwin
Date: Wed, 31 Jul 2024 16:50:53 +0000
Message-ID: <331080.c2260951679@nixpkgs.nixlore.dev>
In-Reply-To: <331080@nixpkgs.nixlore.dev>
References: <331080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331080#issuecomment-2260951679
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce it. When I run `nixfmt` to the old file, nothing changed. I am using latest nixpkgs-unstable `nixfmt-rfc-style`.

I am starting to suspect that the ci workflow is using a different version of `nixfmt`, as suggested by these comments:

```
        run: |
          # pin to a commit from nixpkgs-unstable to avoid e.g. building nixfmt
          # from staging
          # This should not be a URL, because it would allow PRs to run arbitrary code in CI!
          rev=$(jq -r .rev ci/pinned-nixpkgs.json)
          echo "url=https://github.com/NixOS/nixpkgs/archive/$rev.tar.gz" >> "$GITHUB_ENV"
```

Anyways, I won't hold this up for this thing. Let's just merge the fix!
