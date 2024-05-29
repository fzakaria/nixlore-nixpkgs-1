From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Wed, 29 May 2024 12:45:28 +0000
Message-ID: <309025.c2137328200@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2137328200
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not think that we can ever change this default without causing major breakages and potentially causing tremendous damage. Even if we announce this in all places, we probably do not reach enough people that absolutely need to know this and lock them out of there machines.

Since this was spun out in a separate PR, there's probably a lot of context which isn't obvious at first glance:
- the option was introduced because the current behaviour is a root cause for security issues like #31611 ;
- the SSH maintainer requested for the default to be changed when I introduced the option ;
- I already pushed the change of default value back to avoid breaking things in 24.05 ;
- I already tried making the default dependent on `stateVersion`, which would address ~all those concerns... but it causes an [evaluation error] on ofborg:
  apparently, the darwin builders' configuration pull in the OpenSSH NixOS module, but their configuration is also not supposed to depend on `stateVersion` (and a check enforces that)
  In any case, that would be my prefered option, and is listed as a task item in the PR description

[evaluation error]: https://gist.github.com/GrahamcOfBorg/ddcd43987a6ce4cddfcdfbf24522ec39
