From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Fri, 04 Jul 2025 14:22:48 +0000
Message-ID: <299542.c3036474083@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#issuecomment-3036474083
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > all packages need to only add NixOS tests in an `// optionalAttrs hostPlatform.isLinux`
> 
> Can we maybe make this part of what's currently called `setPackage`?

Unfortunately this `optionalAttrs` needs to go in `passthru.tests`. It's the part that would implement the idea "pkg.tests.nixos on darwin is not testing the darwin package. Thus, it shouldn't be there."
