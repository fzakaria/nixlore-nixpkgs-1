From: "opsroller" <opsroller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin
Date: Thu, 20 Mar 2025 18:06:01 +0000
Message-ID: <391407.c2741278089@nixpkgs.nixlore.dev>
In-Reply-To: <391407@nixpkgs.nixlore.dev>
References: <391407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391407#issuecomment-2741278089
X-GitHub-Login: opsroller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin @djgoku Sorry for the intensity, Emacs is literally my lifeline. The real issue is the devil hidden in the details, the reasoning behind the FileDescriptor limits is very well thought out. If this limit is expanded to infinity, what is there to prevent a full on overflow of FileDescriptors, there is a long history of using these kinds of surfaces for attack purposes, as well as performance going to hell. 

To test and fully understand the issue that you are experiencing it would be wise for you to install Xcode and Sign your emacs bundle 'Emacs.app', which you can then open the Instruments application and do a performance deep dive, and it will expose where the exact issue is. I'd be willing to help with this, but I don't see how we could possibly integrate that as an automated step directly within `nixpkgs`. But I do recognize what problems you're encountering and why you want to attack the issue with the aforementioned patch.

I am going to figure out the steps for profiling, and I will post them somewhere accessible and link back to here.
