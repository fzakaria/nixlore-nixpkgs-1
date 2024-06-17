From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] flyctl: 0.2.66 -> 0.2.69
Date: Mon, 17 Jun 2024 15:16:57 +0000
Message-ID: <319879.c2173689531@nixpkgs.nixlore.dev>
In-Reply-To: <319879@nixpkgs.nixlore.dev>
References: <319879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319879#issuecomment-2173689531
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaghavSood hmm... this is happening for me too on on master. Seems ofborg didn't run the tests on darwin on the original PR. Looking at the commit changes in flyctl for 66->69 it seems there were changes to `TestCommand_Execute` in `internal/command/deploy/deploy_test.go`, and so probably that change is what is causing the test to panic on darwin.

I have an overlay to pin flyctl to 66 on my machine, but this may require us to report our findings upstream so they can get out a patch (I can do this probably next week, but if someone else wants to do this sooner please do 😄 )
