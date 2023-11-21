From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers-list.nix: Document (current) invitation process, add get-maintainer.sh
Date: Tue, 21 Nov 2023 15:50:07 +0000
Message-ID: <267084.c1821186876@nixpkgs.nixlore.dev>
In-Reply-To: <267084@nixpkgs.nixlore.dev>
References: <267084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267084#issuecomment-1821186876
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The app would also either have to re-implement, or re-use the code of RFC39 so it doesn't get out of sync.

@zimbatm, do you mean the current invite-script's state that's stored in [`rfc39-record`]?

I'm not sure how safe it would be, to have two different programs manipulating it without some sort of synchronization between the two:
- if they each get their own clone of the state repo, they could fail to sync due to a merge conflict;
- if they are on the same machine and use a shared repo, they could commit broken/partially-written data.

To avoid coupling the two and to minimize complexity, I think it would make more sense to have the invite-app be completely stateless, and ensure the invite-bot adds GH account ids to its list if there's already an invite pending (or if they already are in the team)

The invite-script “should” already do so in principle, since an org admin could have invited a new maintainer before the script ran again, but IDK whether that's the case.  I can check though.

The reason an invite-app doesn't need a list of everyone who's been sent an invite, is that it only sends someone a invite when they interact with the app.

[`rfc39-record`]: https://github.com/NixOS/rfc39-record/blob/main/invitations


> If you're up for it then let's go.

Not sure I'd get to it this week, but yes let's go  :3
