From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nexusmods-app: add release-note for resetting before upgrading
Date: Sat, 08 Feb 2025 18:35:32 +0000
Message-ID: <380423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380423
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

24.11 includes nexusmods-app version 0.6.3, while 25.05 currently has version 0.7.3.

Unfortunately, nexusmods-app is only able to load state from version 0.7.0 and newer. This is because NexusMods.App is still alpha software; until 0.7.1 no method of importing _old_ app state had been implemented.

To clarify, app state includes not only its settings, but also things like "managed" game directories, downloaded mods, etc.

Because 24.11 has a version older than 0.7.0, end-users must be instructed to reset to a clean state themselves, ideally _before_ upgrading. If they do not, the app will crash while attempting to load its state.

Since this is a _breaking change_ for anyone upgrading from 24.11 to 25.05, I've added a "backwards incompatiblity" item to the release notes.

Since the release note explicitly mentions 25.05's nexusmods-app package version, we'll have to remember to update the release notes in future package package updates.

---

I wasn't sure how to use the `redirects add-content` tool correctly, so I ended up adding the redirects manually.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/380423
base-commit: 81b20cbe4e9ba08b296c369e1b1cbe0788fc4a3e
