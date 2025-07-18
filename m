From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Fri, 18 Jul 2025 23:14:41 +0000
Message-ID: <395534.c3091227946@nixpkgs.nixlore.dev>
In-Reply-To: <395534@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#issuecomment-3091227946
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that this uses a very old EOL Electron version (the last one that can use Flash). It would need to have `meta.knownVulnerabilities` set in that case, and we generally [do not want to add new packages that would have that set](https://github.com/NixOS/nixpkgs/blob/64f4c4f8a07663461ba66735cc4608e266c4de93/pkgs/README.md#quick-start-to-adding-a-package). It would also need an unfree licence setting, since the Flash player binary is very much not GPL.

IIRC Ruffle does a pretty good job on the Homestuck flashes these days, though; it’s possible my understanding is out of date and it can be built with a supported version of Electron these days? I believe we’d want to unbundle it and use our Nixpkgs Electron packages in that case.

Edit: Ah, I see that this was already discussed in the thread with @SigmaSquadron. Still, unfortunately I do believe we wouldn’t want to carry the package in the tree as a result. We are quite strict about browser engines, including ones that are much less outdated than the one required to run Flash, and I believe the collection does load external web content and therefore has a non‐trivial attack surface. It’s unfortunate, but… that’s why Ruffle is the way forward for Flash preservation.
