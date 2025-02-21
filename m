From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webpack-cli: 5.1.4 -> 6.0.1
Date: Fri, 21 Feb 2025 19:46:19 +0000
Message-ID: <379373.c2675408446@nixpkgs.nixlore.dev>
In-Reply-To: <379373@nixpkgs.nixlore.dev>
References: <379373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379373#issuecomment-2675408446
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's looking better now, but it failed to build
> 
> [... noBrokenSymlinks errors ...]
> 
> this might be linked to this PR #370750 as a workaround the hook could be disabled afaik

Those are left-over after `npm prune` in combination with npm workspaces used by upstream. See detailed analysis for bitwarden-cli in https://github.com/NixOS/nixpkgs/pull/381564#discussion_r1955116735.

If those are indeed not needed at runtime here either, then you can do the same as in https://github.com/NixOS/nixpkgs/pull/381564/commits/7502af5e86290dc8cd84c796cf01749287c9b5ff here.
