From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unl0kr: add settings to the unl0kr module
Date: Sat, 07 Sep 2024 15:37:47 +0000
Message-ID: <339787.c2335567677@nixpkgs.nixlore.dev>
In-Reply-To: <339787@nixpkgs.nixlore.dev>
References: <339787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339787#issuecomment-2335567677
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the `intel*` is sort of a bridge too far for me, since it's explicitly vendor-specific. I don't mind it being enabled by default but there needs to be a way to disable it.

Here's my solution. We should have an option called something like `enableOptionalModules` which defaults to `true`. Now, this shouldn't interfere with the inclusion of `evdev`. It seems to me that `evdev` is a hard requirement and the lack of it is a current bug. So we probably have to do some `mkMerge` magic to accomplish this. But I think having an option enabled by default that is easy to disable would be important here
