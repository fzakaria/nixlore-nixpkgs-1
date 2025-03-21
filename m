From: "ImLynxie" <ImLynxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport of #389509 to release 24.11
Date: Fri, 21 Mar 2025 15:00:54 +0000
Message-ID: <389756.c2743640912@nixpkgs.nixlore.dev>
In-Reply-To: <389756@nixpkgs.nixlore.dev>
References: <389756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389756#issuecomment-2743640912
X-GitHub-Login: ImLynxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol Tbh the issue really isn't even this PR, it's primarily the fact that we're forced to update plugins when adding new additions to the plugins.json file, which is why I would recommend we open a ticket to separate the update and plugin addition logic, so we're not forced to update the existing plugins on every plugin addition. This in my opinion, would be a more solid solution, or when plugins are updated, we'd need to backport the latest version of IDE's so that compatibility is maintained, however I don't think this should be the case.

If somehow there was an oversight on my part, and there was a way to just add a plugin instead of adding and updating at the same time, that's on me, and I apologize. If that is the case go ahead and revert this PR and I'll go ahead and open a new one.

@apockill Honestly, if I'm not mistaken that just means the plugin is only supported for a version of Jetbrains IDE's that is currently not in nixpkgs. One thing that can be done is add an older version of nixpkgs not including this commit within your flake inputs and pulling the plugins from there. A temporary workaround would probably be that.

@Kernald Same thing with apockill, either we can wait for or request a newer version of Jetbrains IDE's backported to 24.11 or pull the newer version for the unstable branch if that is the version that the plugin is requesting. Tbh, all that this PR does is update plugin versions, hence requiring a newer version of the IDE.
