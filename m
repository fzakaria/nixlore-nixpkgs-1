From: "filips123" <filips123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: init at 2.11.1
Date: Sun, 28 Jan 2024 20:03:28 +0000
Message-ID: <263404.r1847618123@nixpkgs.nixlore.dev>
In-Reply-To: <263404@nixpkgs.nixlore.dev>
References: <263404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263404#pullrequestreview-1847618123
X-GitHub-Login: filips123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any major changes still needed before this can be merged? It mostly looks fine to me (although I don't have experience with NixOS), but I also have a few questions and suggestions.

First, there are a few suggestions for the meta details, and the related question regarding the `mainProgram` option.

The second question is whether `wrapProgram` should also be used with the `firefoxpwa-connector` executable. It's possible to launch PWAs from `firefoxpwa-connector` (for example, when launching PWA from the extension), so maybe it also needs to be wrapped so that Firefox has all the required libraries.

Another question is how updates will be handled. Is it possible to automatically update the package in the repository when a new version is released upstream, or will maintainers need to manually update the package? Also, approximately how long does it take for a new version to be available to users after it is released upstream?

The final question is how exactly will users need to install the package to make it work with the extension. Or more specifically, is it fine if I just say "add the following options to the configuration" (the options from the long description) in my documentation, and everything should work once the user adds them?
