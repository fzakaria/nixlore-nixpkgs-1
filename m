From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: add storageLocation setting
Date: Thu, 10 Oct 2024 22:08:17 +0000
Message-ID: <347597.c2406125487@nixpkgs.nixlore.dev>
In-Reply-To: <347597@nixpkgs.nixlore.dev>
References: <347597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347597#issuecomment-2406125487
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The systemd service has DynamicUser on, so it's not likely to be able to write outside the state directory. What's your usecase for this?

Good point- I was thinking to set `stateDirectory=${storageLocation}`: I can add that in this PR (I suppose there's no reason not to), but was planning on not embedding that directly in the module. As the `storageDataPath` is passed as part of the exec command, rather than as environment/parameterized, overriding it (and not changing the module) would require keeping in sync with how other flags are set/escaped/formatted (whereas the `stateDirectory` option is additive).

An alternative might be to deprecate/remove all of `-storageDataPath`, `-retentionPeriod`, and `httpListenAddr`, and expect all of them to  be set through `extraOptions`; that's perhaps most consistent, but less user friendly and breaking to those already using the option.


In my case, specifically, I'm running with an impermanence-style setup, so `/var/lib/victoriametrics` is erased on boot- I'd prefer to specify a safe location over symlinking/overlay mounting, as that sometimes brings unnecessary problems.



What's your preference for solution @yorickvP - set `stateDirectory=${storageLocation}`, remove all parameterized flags, or the PR as is?
