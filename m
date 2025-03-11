From: "happenslol" <happenslol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vesktop
Date: Tue, 11 Mar 2025 13:48:30 +0000
Message-ID: <382379.c2714364468@nixpkgs.nixlore.dev>
In-Reply-To: <382379@nixpkgs.nixlore.dev>
References: <382379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382379#issuecomment-2714364468
X-GitHub-Login: happenslol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I recently began hitting this, ZFS user as well. I get this without overriding any derivation argument. Is there a workaround, or does this simply mean that using packages that rely on pnpm is not possible, and finding alternatives is necessary?
> 
> Edit: So, as a very stupid solution, I ran a quick loop to attempt rebuilding again and again after waiting 10 seconds (not sure if the wait is actually necessary). Eventually, after a couple of minutes, the build succeeded. It looks like this is a behavior that is not 100% of the time.

When I ran into this, the solution that worked short term was putting `/tmp` on a `tmpfs`. Basically `mount -t tmpfs -o size=20Gi tmp /tmp` and then the build should work normally since it's now in ram.
