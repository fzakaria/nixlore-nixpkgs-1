From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Thu, 05 Jun 2025 17:11:42 +0000
Message-ID: <379731.c2945327338@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2945327338
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Masum (@JohnRTitor) -- I agree with @nezia1 that we shouldn't hold this PR on reviews and positive acceptance from every DE.
> 
> There's a lot of value in getting this now long-delayed update/deprecation/replacement into unstable so that users can report whether stuff works all the way.
> 
> The standard of care -- as I see it -- is to ensure that GNOME is working correctly, and that the other DEs aren't immediately broken by running their NixOS tests. Everyone signing off in a world with volunteer effort and divided attention -- as I know my attention is divided! -- only yields long cycles and frustration.
> 
> I'm open to being wrong about the standard of care in this case, but I think I'm right in general... and _descriptive_ in the sense of that being the standard of care most taken around nixpkgs. We use our high commit/merge velocity to unbreak stuff all the time!

If anything, I could switch to an override for `elementary-session-settings`, to ensure no breakage as patching it is probably not the correct way. It would also still allow to build with a simple override, and would limit changes to this specific package if anything breaks.

EDIT: Actually, this might be troublesome since they have equivalent functionality and gcr-ssh-agent is enabled on elementary-session-settings. Let's just try it like this, it *shouldn't* cause any issues
