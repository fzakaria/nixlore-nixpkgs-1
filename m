From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-plugin: init at unstable-2025-01-28
Date: Fri, 14 Feb 2025 06:57:42 +0000
Message-ID: <352330.c2658425228@nixpkgs.nixlore.dev>
In-Reply-To: <352330@nixpkgs.nixlore.dev>
References: <352330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352330#issuecomment-2658425228
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, bumped to current master. See commit message for the rationale behind that.


- The bash/zsh/fish completions issue has been fixed upstream at https://github.com/mstoeckl/swaylock-plugin/commit/541f9f166abda40dae7a5896bf55796b1c539d6a
- The patch has been merged, it was no longer necessary.
- Wrapped swaybg. I originally thought it was only triggered as a plugin, but it seems to be used as a fallback when no plugin is specified there: https://github.com/mstoeckl/swaylock-plugin/blob/ac02c528bce8f529f33c85065d77eac1aceccbe5/main.c#L2368 . I guess it won't hurt to wrap it.

I don't think we should wrap **all** the plugins, I'd assume the user not to use all of them by default. But that's debatable, I'm open to add them if you think I'm wrong on that one.

Note: we're missing some plugins in Nixpkgs (shaderbg, rwalkbg, wscreensaver, windowtolayer), and packaging all of them is definitely out of scope for this PR.
