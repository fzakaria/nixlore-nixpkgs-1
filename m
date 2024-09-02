From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: disable update notification
Date: Mon, 02 Sep 2024 13:20:37 +0000
Message-ID: <338703.r2275652756@nixpkgs.nixlore.dev>
In-Reply-To: <338703@nixpkgs.nixlore.dev>
References: <338703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338703#pullrequestreview-2275652756
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I keep google-chrome-stable at the release version.

As in, when nixos-24.05 is released back in late May? That was released with Chrome 124 AFAIK. Pinning a browser is never a good idea as updates have important security fixes. 

We try to update Chrome on a best effort basis, with each and every new Chrome release is backported to stable-nixos. 

The warning popup on a browser itself is a mechanism to notify the user the user that a new release is available (automatic update is not possible on NixOS, I understand that). But it should serve as a reminder for users to just update their channels and rebuild their system.

I am not keen on modifying the default behaviour of a package for _all NixOS users_, which cannot be disabled at all from their end. Those who want to disable this pop-up, should do it themselves via the `commandLineArgs` override.
