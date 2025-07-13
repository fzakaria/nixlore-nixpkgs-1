From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-web: how to customize config.json?
Date: Sun, 13 Jul 2025 08:16:35 +0000
Message-ID: <286503.c3066712917@nixpkgs.nixlore.dev>
In-Reply-To: <286503@nixpkgs.nixlore.dev>
References: <286503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286503#issuecomment-3066712917
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CLI I started could be extended to handle this use case. Admittedly I didn’t think long about it but it should work. The advantage it has is it’s in C# and directly taps into the jellyfin libraries. Check the code you’ll see it was deceptively simple to handle the full setup wizard with it compared to other implementations needing to reverse engineer what the jellyfin server is doing https://github.com/jellyfin/jellyfin/pull/14422. As someone who learning C# just for this, the hard part was figuring out the dependency injection part but now that’s done.

I used it successfully to make the initial Jellyfin setup declarative in my project https://github.com/ibizaman/selfhostblocks/commit/82977bd23947a993aeba83434d4b73a2e285e4b1
I’d be happy to upstream this but not sure how to start the conversation about this. I could just create a PR but it would be quite a substantial one.

One of the features I’ll be adding is plug-in management because I want declarative LDAP and SSO integration.
