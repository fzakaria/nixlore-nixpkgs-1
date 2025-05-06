From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: 2.4.0 upgrade broken
Date: Tue, 06 May 2025 13:48:32 +0000
Message-ID: <402135.c2854653001@nixpkgs.nixlore.dev>
In-Reply-To: <402135@nixpkgs.nixlore.dev>
References: <402135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402135#issuecomment-2854653001
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The v1 and v2 api endpoints got deprecated with version > 2 of netdata. You can see the deprecation warning in the release notes https://github.com/netdata/netdata/releases/tag/v2.5.0. The v3 dashboard is also the localhost dashboard so you need `withCloudUi = true`. 

The `withDBengine = false` was a mistake on my end when testing the broken build. I'll revert it back to the correct default when I update the package to 2.5.0. It currently does nothing since it's currently always enabled even if you set it to false. Update to 2.5.0 #404786

I'll also try to get to fixing this issue this week.
