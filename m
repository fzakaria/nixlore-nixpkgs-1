From: "catouc" <catouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Hyprshade not having default shaders
Date: Mon, 01 Apr 2024 01:09:31 +0000
Message-ID: <300424.c2028989181@nixpkgs.nixlore.dev>
In-Reply-To: <300424@nixpkgs.nixlore.dev>
References: <300424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300424#issuecomment-2028989181
X-GitHub-Login: catouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I just realised that the systemd user service provided by `hyprshade install` cannot find the shaders when using `postInstall`, but changing it to `postFixup` fixes this, so perhaps change that.

Pushed a new change with that, the test still works so it's fine from that front.

>You can test this by using my fix for the systemd user service here https://github.com/NixOS/nixpkgs/pull/299984 and after following the [instructions for scheduling on Hyprshade's README](https://github.com/loqusion/hyprshade?tab=readme-ov-file#scheduling).

I'll see when I get around to this, got a long flight ahead.


Speaking of tests, I did try a quick `passthru.tests` test but found that `hyprshade` actually depends on `hyprctl`, but I see that the MR you linked earlier does include hyprland so maybe it's fixed in that already.
