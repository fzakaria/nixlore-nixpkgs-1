From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: init at 2.5.11
Date: Sat, 28 Sep 2024 17:48:58 +0000
Message-ID: <343156.c2380846925@nixpkgs.nixlore.dev>
In-Reply-To: <343156@nixpkgs.nixlore.dev>
References: <343156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343156#issuecomment-2380846925
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's at `/usr/sbin/ioreg` and is an interface to IOKit.

Neither of these worked:
1. Adding `/usr/sbin` to `PATH`
2. Adding `darwin.apple_sdk.frameworks.IOKit` to `nativeCheckInputs`

It's being called from https://github.com/denisbrodbeck/machineid/blob/master/id_darwin.go to get the machine-specific uuid. I'm not a golang person, so I'm not sure if you could stub this out to return a fixed uuid.

Honestly, these look like integration tests more than unit tests. If you want to run them all the time, it may have to happen in a passthrough  test.
