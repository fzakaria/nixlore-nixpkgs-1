From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should options mentioned in old release notes have to be up to date?
Date: Fri, 18 Jul 2025 06:26:42 +0000
Message-ID: <385073.c3087215631@nixpkgs.nixlore.dev>
In-Reply-To: <385073@nixpkgs.nixlore.dev>
References: <385073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385073#issuecomment-3087215631
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how it solves the issue of "we shouldn't add/change released release notes on master" though.
> 
> I assume adding a file would count as adding an entry to the unstable release notes, which is not correct if the change will be backported.

There would be only one folder `.../release-notes/` on both branches. This folder is not version specific. Thus, when you create a new file it counts for 25.11 on master - but the same file, when it is backported in the same location counts for 25.05 on the stable branch. 

> Additionally, it would be impossible to use this system to modify existing entries, since we're proposing those files get deleted on release.

You can modify entries *which were added in this cycle* (these files still exist). You can't modify an entry that had been created on 25.05 already and is not part of the 25.11 release notes - correct. But that's really a change that *only* happens on 25.05, so it should be dealt with during the backport.
