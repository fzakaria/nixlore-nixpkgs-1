From: "iamcult" <iamcult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicode-emoji: 15.0 -> 15.1
Date: Mon, 13 May 2024 15:59:37 +0000
Message-ID: <310957.c2108096038@nixpkgs.nixlore.dev>
In-Reply-To: <310957@nixpkgs.nixlore.dev>
References: <310957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310957#issuecomment-2108096038
X-GitHub-Login: iamcult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to a member of the Unicode staff, the test file that caused this breakage is 403 due to too many requests.

> Emoji-test.txt is a test file that should not be needed for installed applications. There have been processes in the wild that apparently try downloading this file when their app is installed, and the hit traffic has been overwhelming our server. 

It seems that 2 other packages in nixpkgs explicitly reference this test file, [here](https://github.com/NixOS/nixpkgs/blob/d2ed14aa4f912254c578fc19b842f2910c9146be/pkgs/by-name/em/emocli/package.nix#L15) and [here](https://github.com/NixOS/nixpkgs/blob/d2ed14aa4f912254c578fc19b842f2910c9146be/pkgs/applications/networking/browsers/ladybird/default.nix#L83).

Perhaps a better solution would be to remove the test file altogether, possibly switching those other two to pull from unicode individually.
