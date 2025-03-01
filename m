From: "codiecher" <codiecher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```onedrive v2.5.3``` service does not exist
Date: Sat, 01 Mar 2025 13:14:12 +0000
Message-ID: <363336.c2692198431@nixpkgs.nixlore.dev>
In-Reply-To: <363336@nixpkgs.nixlore.dev>
References: <363336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363336#issuecomment-2692198431
X-GitHub-Login: codiecher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay so I might have found a way to fix this. Had the same issue with another user-level service. Deleting the service from `~/.config/systemd/user/` fixed it. Willing to bet it would work with this one too.

> Update: That was it. The service works just fine after deleting `onedrive*.service` from `~/.config/systemd/user/`. Maybe this could be a build step for this package. Or maybe a build step could be to disable the service if it is enabled during build in order to avoid a dangling service like this. Thoughts?

This solution worked for me as well. I updated from NixOS 24.05 to 24.11 using flakes.
