From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Tue, 28 Jan 2025 03:35:19 +0000
Message-ID: <369283.c2617774156@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2617774156
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sense, but I am wondering the need for manually defined/overridden Typst packages in nixpkgs. It is possible for users to override some of packages from the Typst Universe due to outdated versions, or because they want to patch the package for some specific features. Thus it makes sense to make it extensible.

However, I don't see the reason to have a part for manually defined Typst packages in nixpkgs --- as we are not going to add new packages because we are assigning the Typst packages into the `preview` namespace in our typst environment and `preview` simply is for packages from the Typst Universe. Also currently there is no need to patch a single Typst package, as they are directly pulled from the official mirror site and they should work as they are. Because of aforementioned points, I say we leave that part behind and add it back when needed.
