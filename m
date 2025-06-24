From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 14:02:00 +0000
Message-ID: <419481.c3000636612@nixpkgs.nixlore.dev>
In-Reply-To: <419481@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#issuecomment-3000636612
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Stale labeling doesn't work as expected, yet in #238561. This should not be stale!

Would be interesting to know what `latest_event_at` was bound to for that PR...

Inspecting locally

```sh
gh api /repos/NixOS/nixpkgs/issues/238561/timeline
```

Produces: [events.json](https://github.com/user-attachments/files/20885155/events.json)

- The latest event is your cross-reference
- Then `labeled` created_at `2025-06-24T13:44:50Z` by `nixpkgs-ci[bot]` (from the run)
- Then another `labeled` created_at `2025-06-24T13:26:45Z` by `nixpkgs-ci[bot]`
- Then a `reviewed`; this doesn't have `created_at`, but instead has `"submitted_at": "2025-06-24T13:10:35Z"`
