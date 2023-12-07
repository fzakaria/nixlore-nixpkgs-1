From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitkraken: commit graph not rendered
Date: Thu, 07 Dec 2023 18:02:54 +0000
Message-ID: <267434.c1845857588@nixpkgs.nixlore.dev>
In-Reply-To: <267434@nixpkgs.nixlore.dev>
References: <267434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267434#issuecomment-1845857588
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nicolas-goudry  Your nifty git patch is still the most robust solution right now :+1: So I'd keep it in your current PR for GitKraken 9.10.0.

Perhaps we keep this issue open to try and find a solution that wrangles the bundled git executables so they work?

- I noticed the bundled `git` and `libexec/git-core` in GitKraken requires `zlib`, so I've included that in my local build and corrected the rpath. Even so, the commit graph fails to render.

- The bundled NodeGit that `gitkraken` invokes is linked against OpenSSL 1.1.1, which is now marked as insecure in nixpkgs 23.11, so not something we should ship. Not sure how to take that.

Here's my gitkraken config which is derived from your https://github.com/NixOS/nixpkgs/pull/272139, adding `zlib`, `libGL` and correcting the rpath for the assorted git binaries.

- https://github.com/wimpysworld/nix-config/blob/main/pkgs/gitkraken.nix
