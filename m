From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 15 Dec 2023 15:09:55 +0000
Message-ID: <272380.r1784323056@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#pullrequestreview-1784323056
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

(Approval for the general approach and the change to the derivation I maintain - `jadx` - but I haven't reviewed in details the generic implementation.)

I'm sad that we're vendoring lockfiles and increasing the size of nixpkgs. On the other hand, from what I'm seeing in this PR and the documentation you've written, I trust that you've done enough research in the area to weigh the pros/cons, and it's hard to disagree with the massive simplification of the Nix derivations using Gradle with this PR.

Two things I'm noting - though I don't personally think they should be seen as blockers:
- It would be nice to have a working example of a Gradle derivation with an `updateScript`. In fact: since the MITM deps update is basically common to all Gradle derivations, can we also have a default `updateScript` which works for most of them?
- I would strongly prefer having the auto-generated file (`deps.json` ) contain some kind of comment which says it's auto-generated and documents the command to use to regenerate it. I understand JSON makes that annoying. I wonder how tied we are to JSON in this case. Right now, someone needs to go find the documentation in a completely separate place, which is suboptimal.
  - EDIT: I see you mentioned something similar in https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1858014766 as I was writing this comment :)

Reviewed-by: delroth <delroth@users.noreply.github.com>
