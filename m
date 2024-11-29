From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: let users specify configuration file paths
Date: Fri, 29 Nov 2024 00:41:03 +0000
Message-ID: <358559.c2506891198@nixpkgs.nixlore.dev>
In-Reply-To: <358559@nixpkgs.nixlore.dev>
References: <358559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358559#issuecomment-2506891198
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This makes sense to me, but I am concerned about someone specifying both a file and an inline config and having the inline config silently ignored. (I do see you document that the file takes precedence.) Do you think we should error out if both are specified?

I was imagining someone might define `configuration` as a default in some shareable NixOS config. Consumers can then override by redefining `configuration` or just using `configurationFile`. In the latter case, erroring out creates bad UX.

It looks like several other modules which offer both attribute set and path options for configurations (e.g. `services.gitlab-runner`, `virtualisation.containerd`) also make the path option take precedence over the attribute set rather than failing builds.
