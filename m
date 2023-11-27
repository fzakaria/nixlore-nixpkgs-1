From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] workflows/check-by-name: Limited and exponential retries
Date: Mon, 27 Nov 2023 21:51:10 +0000
Message-ID: <270496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270496
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

We've had a recent PR CI mass failure event, ultimately caused by the mergeability check GitHub API not returning a result, which could be related to a [recent GitHub incident](https://www.githubstatus.com/incidents/66vhjmd266r9).

But due to the `pkgs/by-name` check workflow not backing off appropriately between retries, it pummeled the API, resulting in exceeding the API rate limit:

https://github.com/NixOS/nixpkgs/actions/runs/6986875738/job/19012809808

This commit improves that for the future by implementing a retry strategy limited to three retries, with exponential backoff. This means that the failure of one PR shouldn't affect others (they all use the same GITHUB_TOKEN with a shared rate limit).

## Things done
- [x] Tested that the workflow still runs and doesn't have a syntax error: https://github.com/tweag/nixpkgs/pull/78
- [x] Tested that the added code path works locally

---
GitHub: https://github.com/NixOS/nixpkgs/pull/270496
base-commit: b342acf2af6f53fa2144353e3c609b8adac827c5
