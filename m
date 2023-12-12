From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qmk: ensure plugdev groups exists
Date: Tue, 12 Dec 2023 08:34:52 +0000
Message-ID: <272506.c1851531429@nixpkgs.nixlore.dev>
In-Reply-To: <272506@nixpkgs.nixlore.dev>
References: <272506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272506#issuecomment-1851531429
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few scenarios:

1. no plugdev group and therefore no user added to the group
2. plugdev group exists but no user is added to it
3. plugdev group exists and user is added

In case of scenario 1, we get an error that the group doesn’t exist which is at least *some* indication that things will not work.

In scenario 2, things will just silently fail.

Scenario 3 obviously works.

I’m thinking something along the lines of a warning in case the group is defined but it has no members.
