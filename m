From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: use makeShellWrapper instead of makeWrapper
Date: Fri, 25 Oct 2024 08:41:32 +0000
Message-ID: <351097.c2437226172@nixpkgs.nixlore.dev>
In-Reply-To: <351097@nixpkgs.nixlore.dev>
References: <351097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351097#issuecomment-2437226172
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > sometimes it is beneficial to switch it in overlay to makeBinaryWrapper, but gzip is injecting shell expansion that doesn't work binary wrapper.
> 
> You can always override in the overlay. Why isn't that enough here?

Yes, I can, and that is what I am doing. The issue is that if you do not know about it and thus do not do it, you get pretty cryptic errors when fetching packages (`gzip: ${GZIP_NO_TIMESTAMPS:+-n}.gz: No such file or directory`). I think that if the package relies on the wrapper being a shell, then it should explicitly pull in the shell variant and not rely on it being the default option.
