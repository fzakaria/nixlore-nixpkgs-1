From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lima-bin: 0.22.0 -> 1.0.7; fix x86_64-darwin build
Date: Mon, 12 May 2025 13:17:34 +0000
Message-ID: <404822.c2872545225@nixpkgs.nixlore.dev>
In-Reply-To: <404822@nixpkgs.nixlore.dev>
References: <404822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404822#issuecomment-2872545225
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @booxter,

Thanks for the update. I see that you added the linux lima as a dependency to this derivation. 

I then just realized that with the new macos sdk bump we should be able to build lima from source again thus we do not need lima-bin anymore. Historically, we only needed lima-bin for colima on darwin to use the new Apple's [Virtualization.framework](https://developer.apple.com/documentation/virtualization) aka vz feature: https://github.com/NixOS/nixpkgs/pull/209171.

So if colima works with the source build of lima again, then I don't think that it makes sense to maintain the binary build anymore.
