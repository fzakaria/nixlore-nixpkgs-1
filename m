From: "krostar" <krostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.anything: remove custom logic for lists
Date: Sun, 08 Sep 2024 10:51:07 +0000
Message-ID: <340202.c2336638325@nixpkgs.nixlore.dev>
In-Reply-To: <340202@nixpkgs.nixlore.dev>
References: <340202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340202#issuecomment-2336638325
X-GitHub-Login: krostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Thank you for your comments.

I don’t have the same level of expertise as you both do, so I’m not in a position to weigh in on whether users should or shouldn’t use types.anything in its current implementation, nor on how to rework it to better serve all users. I’m interested in following the discussion and can share my opinion and personal use cases if you’re interested. However, I think that broader discussion might be better suited for another venue or PR.

The intent of this PR is not to break existing behavior or to overhaul the way types.anything works. The goal is to remove the potentially unwanted specific behavior regarding lists, which—except for sets, which are recursively merged—differs from other types handled by types.anything (only merging equal values), as [discussed here](https://discourse.nixos.org/t/lib-types-anythings-merge-function-behavior-regarding-lists/51708/2?u=krostar).

That said, this PR does change existing behavior by allowing multiple lists with identical values to be accepted, whereas they were not before. I don’t see this as a breaking change since code that evaluated successfully before will still evaluate successfully with the same result after. The original code was intended (based on the comments) to prevent unsafe behavior, and I don’t see this change introducing any new risks.

>How do we know that's the user intent?

The only scenario where this might cause an issue is if the user intends for types.anything to fail when multiple lists with the same values are evaluated.

>What if the list is not interpreted as a set by the configuration system this is used for?

I apologize, but I’m not entirely sure what you mean here. Could you please clarify?

I’m not looking to delve into the anythingWith idea at this time, as I believe that’s a larger discussion that might be better suited for a separate initiative with contributors who have more historical knowledge.

How would you suggest we proceed with this PR to move forward?
