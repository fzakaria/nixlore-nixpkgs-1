From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 14:37:35 +0000
Message-ID: <419481.rc2164205215@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2164200690@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2164200690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2164205215
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -215,11 +215,28 @@ jobs:
> [...]
> +                      ...context.repo,
> +                      issue_number,
> +                      per_page: 100
> +                    }
> +                  ))
> +                  // We also ignore base_ref_force_pushed, which will not happen in nixpkgs, but
> +                  // is very useful for testing in forks.
> +                  .findLast(({ event }) => !['labeled', 'unlabeled', 'base_ref_force_pushed'].includes(event))

Looks like event types are documented here: https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28

- [assigned](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#assigned)
- [automatic_base_change_failed](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#automatic_base_change_failed)
- [automatic_base_change_succeeded](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#automatic_base_change_succeeded)
- [base_ref_changed](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#base_ref_changed)
- [closed](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#closed)
- [commented](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#commented)
- [committed](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#committed)
- [connected](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#connected)
- [convert_to_draft](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#convert_to_draft)
- [converted_to_discussion](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#converted_to_discussion)
- [cross-referenced](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#cross-referenced)
- [demilestoned](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#demilestoned)
- [deployed](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#deployed)
- [deployment_environment_changed](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#deployment_environment_changed)
- [disconnected](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#disconnected)
- [head_ref_deleted](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#head_ref_deleted)
- [head_ref_restored](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#head_ref_restored)
- [head_ref_force_pushed](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#head_ref_force_pushed)
- [labeled](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#labeled)
- [locked](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#locked)
- [mentioned](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#mentioned)
- [marked_as_duplicate](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#marked_as_duplicate)
- [merged](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#merged)
- [milestoned](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#milestoned)
- [pinned](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#pinned)
- [ready_for_review](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#ready_for_review)
- [referenced](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#referenced)
- [renamed](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#renamed)
- [reopened](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#reopened)
- [review_dismissed](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#review_dismissed)
- [review_requested](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#review_requested)
- [review_request_removed](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#review_request_removed)
- [reviewed](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#reviewed)
- [subscribed](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#subscribed)
- [transferred](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#transferred)
- [unassigned](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#unassigned)
- [unlabeled](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#unlabeled)
- [unlocked](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#unlocked)
- [unmarked_as_duplicate](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#unmarked_as_duplicate)
- [unpinned](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#unpinned)
- [unsubscribed](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#unsubscribed)
- [user_blocked](https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28#user_blocked)
