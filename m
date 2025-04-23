From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: wineWowPackages.stable consistently crashes on startup with Unhandled page fault
Date: Wed, 23 Apr 2025 04:08:00 +0000
Message-ID: <399714.c2823003099@nixpkgs.nixlore.dev>
In-Reply-To: <399714@nixpkgs.nixlore.dev>
References: <399714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399714#issuecomment-2823003099
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now bisecting again assuming that there's a second issue which coincided with the libexpat issue. I masked out the libexpat issue by forcing expat version to be 2.6.4 during each bisect step. There's ~10 revisions remaining to test, but the candidate commit that makes most sense seems to be #388157. There's recent Wine bug about it https://bugs.winehq.org/show_bug.cgi?id=57819, and from Wine changelog it seems to be fixed in Wine 10.2. So looks like current wine-staging should work, if not for the libexpat issue? (I'm testing only stable at the moment). I'll test that after I finish bisecting.
