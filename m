From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch to fix misclassification of some zip files
Date: Sun, 27 Apr 2025 16:53:02 +0000
Message-ID: <402115.c2833545827@nixpkgs.nixlore.dev>
In-Reply-To: <402115@nixpkgs.nixlore.dev>
References: <402115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402115#issuecomment-2833545827
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A correct PR:

- https://github.com/NixOS/nixpkgs/pull/402318

BTW, the following Bash script excerpt was written by a LLM for me, and it helps me avoid creating PRs targeting the wrong branches. It works by inferring the nixpkgs branch from which the commits of the 'feature branch' descended:

```bash

feature_branch="$(git rev-parse --abbrev-ref HEAD)"
# Arbitrarily large number
_best_distance=999999999

# Check a list of possible parent branches
for parent in \
    $(git br | grep release | sort | head -1) \
    $(git br | grep staging | sort | head -1) \
    $(git br | grep staging-next | sort | head -1) \
    staging-next \
    staging \
    master; do
    if git show-ref --verify --quiet "refs/heads/$parent"; then
        ancestor=$(git merge-base "$feature_branch" "$parent")
        distance=$(git rev-list --count "$ancestor..$feature_branch")

        if [ "$distance" -lt "$_best_distance" ]; then
            _best_distance=$distance
            best_parent=$parent
        fi
    fi
done

if [ -n "$best_parent" ] && [ "$_best_distance" -lt 1000 ]; then
    echo "Best guess for parent branch: $best_parent"
else
    # TODO: Maybe don't exit if --base was used in "$@"?
    echo "No suitable parent branch found."
    exit 2
fi
```

I use it with:

```
gh pr create --base "$best_parent"
```

To make sure I use the right base.
