From: "sdb9696" <sdb9696@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ring-doorbell: 0.7.7 -> 0.8.0
Date: Sat, 11 Nov 2023 17:12:47 +0000
Message-ID: <266874.c1806868506@nixpkgs.nixlore.dev>
In-Reply-To: <266874@nixpkgs.nixlore.dev>
References: <266874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266874#issuecomment-1806868506
X-GitHub-Login: sdb9696
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's possible this is a breaking change for Home Assistant: https://github.com/tchellomello/python-ring-doorbell/releases/tag/0.8.0
> 
> Add custom exceptions and encapsulate oauth error handling by @sdb9696 in [tchellomello/python-ring-doorbell#304](https://github.com/tchellomello/python-ring-doorbell/pull/304) This is a breaking change as consumers who currently handle oauth exceptions directly will need to handle the new exceptions instead
> 
> Unfortunately I no longer have Ring doorbells so I can't test it.

Hi Graham, apologies I don’t understand how this repository works and what kind of things you’re merging/checking but to clarify: 

- This *won’t* be a breaking change for home assistant because there is a home assistant code change included in the library dependency bump to use the new exception types.
- This will be a breaking change for other consumers who currently catch OAuthlib exceptions and will now have to capture ring_doorbell exceptions. Hence the release number increment is minor rather than patch.
