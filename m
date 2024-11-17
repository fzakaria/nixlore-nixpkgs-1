From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Parallel GH actions workflow for Nixpkgs eval
Date: Sun, 17 Nov 2024 17:53:48 +0000
Message-ID: <356023.rc1845549300@nixpkgs.nixlore.dev>
In-Reply-To: <356023.patch.fbbe972898fc@nixpkgs.nixlore.dev>
References: <356023@nixpkgs.nixlore.dev> <356023.patch.fbbe972898fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356023#discussion_r1845549300
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -0,0 +1,45 @@
> [...]
> +            echo "Checking the merge commit $mergedSha"
> +            echo "mergedSha=$mergedSha" >> "$GITHUB_ENV"
> +          else
> +            # Skipping so that no notifications are sent
> +            echo "Skipping the rest..."
> +          fi
> +          rm -rf base
> +      - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2

I wonder why we are using commit hashes here instead of static tags?
