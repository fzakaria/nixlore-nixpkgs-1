From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: init at 2.5.11
Date: Sat, 28 Sep 2024 22:37:13 +0000
Message-ID: <343156.c2381013432@nixpkgs.nixlore.dev>
In-Reply-To: <343156@nixpkgs.nixlore.dev>
References: <343156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343156#issuecomment-2381013432
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sarahec I just want to know how to find `ioreg` on darwin. It should be in some place. Disabling test is stupid.

`ioreg` is part of the [IOKitTools][1] source release, which is not currently packaged.

I spent some time this evening packaging it for the Darwin refactor, so it will be available once that lands for 24.11. Note that it will require 11.0. One of the binaries depends on the perfdata private framework, which is not available on older versions of macOS.

[1]: https://github.com/apple-oss-distributions/IOKitTools
