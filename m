From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Fri, 25 Apr 2025 10:45:29 +0000
Message-ID: <399404.c2830068709@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2830068709
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the packages attempting to download stuff in prepack (for git deps) or postInstall are very annoying, and have to be handled on a package by package basis. But IMO every one of them we encounter is a win for this type of packaging, because it exposes something that was potentially unsafe with the old method.
Disabling the build scripts is one way to handle it, but needs to be decided on a case-by-case basis and might unexpectedly break things (also at runtime).

I noticed the issue of patching shebangs before running rebuilds, and was planning something like this (would have been included in the push to your ytmdesktop branch once you responded): https://github.com/NixOS/nixpkgs/commit/02e3b558b5ffbd754015272ab21f9e4163baf5ad

@Kranzes [solved the extra flags in openbao](https://github.com/NixOS/nixpkgs/pull/394995/files#diff-50340dcab574598c63ef1be7e0e068f00c4cf7629367e8109f67e543a5acc84fR24) using YARN_ENABLE_SCRIPTS environment variable, but I'd accept a merge request adding `yarnInstallFlags`.
