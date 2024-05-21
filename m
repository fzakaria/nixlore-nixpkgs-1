From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-by-name: remove concurrency group
Date: Tue, 21 May 2024 22:55:08 +0000
Message-ID: <313345.c2123561775@nixpkgs.nixlore.dev>
In-Reply-To: <313345@nixpkgs.nixlore.dev>
References: <313345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313345#issuecomment-2123561775
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't think about notifications from canceled runs when adding the concurrency group.

I'm wondering if we can do some api inspection on `edited` events and early return if base branch is not changed.

gpt-4o came up with this:

```yaml
jobs:
  check:
    runs-on: ubuntu-latest
    timeout-minutes: 10

    steps:
      - name: Checkout code
        uses: actions/checkout@v2

      - name: Check event name and base branch change
        id: check_event
        run: |
          if [[ "${{ github.event_name }}" == "edited" ]]; then
            # Fetch the past event data to compare the base branch
            pr_number=${{ github.event.pull_request.number }}
            repo=${{ github.repository }}

            # Use GitHub CLI to fetch pull request events
            pr_events=$(gh api -H "Accept: application/vnd.github+json" /repos/${repo}/pulls/${pr_number}/events)
            last_event=$(echo "$pr_events" | jq -r '. | map(select(.event == "edited")) | last')

            # Compare the base branch in the current and previous event
            base_before=$(echo "$last_event" | jq -r '.base.ref')
            base_after=${{ github.event.pull_request.base.ref }}

            if [[ "$base_before" == "$base_after" ]]; then
              echo "The base branch did not change. Exiting."
              exit 0
            else
              echo "The base branch changed from $base_before to $base_after. Continuing."
            fi
          fi
```

I'm ok with removing the concurrency group for now. I may look into the above more later.
