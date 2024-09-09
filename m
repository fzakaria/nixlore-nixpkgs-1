From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] maintainers/scripts/activity: review management tool
Date: Mon, 09 Sep 2024 03:00:05 +0000
Message-ID: <340663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adding `maintainers/script/activity/activity.bb`, for performing maintenance tasks on issues, prs, as well as nixos maintainers themselves.

Right now it's mostly a dev environment for interacting with the github gql API, as well as `maintainers-list.nix`.

#### Currently implemented

There is functionality for querying github graphql and search apis with an access token, handling errors and displaying rate-limit credits. Besides its CLI, it has a REPL for developing and interacting with the data.

CLI tasks:

- Find latest issue/pr comment from user within NixOS
- Find latest contribution from user (as per profile page) within NixOS
- Find latest commit, PR or Issue created by user within NixOS
- Emit `maintainer-list.nix` as JSON
- Start a GraphiQL UI with the github API, for finding new and interesting queries

The find tasks may seem slightly random, but they represent three different methods for finding maintainer activity in the github API, and might be useful in different ways. Please refer to the `*.gql` files for a rough overview.

#### In reach

Before continuing with this, I'll need feedback on what would actually be useful to reviewers, who deal with many different issues and PRs.

A few things, that I could imagine to be straightforward to implement:

- Find open issues and PRs, that a maintainer participates in or has been pinged into
  - filter by whether another maintainer has responded?
  - for trivial search queries, just xdg-open a github search page into the browser
- Generalize queries, e.g. find all PRs to which no maintainer responded / in X time / despite continued user activity / ...?
- Create a standardized PR for retiring a maintainer from the list?
- ...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/340663
base-commit: 072a683017ab0e63ddcae3d6d38cc4be7e64fd0f
