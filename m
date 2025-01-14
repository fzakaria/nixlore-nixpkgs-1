From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Tue, 14 Jan 2025 11:56:38 +0000
Message-ID: <366190.c2589723449@nixpkgs.nixlore.dev>
In-Reply-To: <366190@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#issuecomment-2589723449
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@snaakey Thanks for taking a look! Having a check requiring Users to set the package option when `checkConfig` is set to false sounds like an intersting idea. I'll look into it.

My worry with keeping bird2 as the default is that it's unclear how long both versions will be maintained. Probably long enough for the rather short stable window of NixOS, but still, i would prefer to do the switch for 25.05 and be done with it.
And with us switching from `services.bird2` to `services.bird` it already requires manual intervention by every single user and that should already be quite a warning that something is happening. Switching later doesn't have that same benefit and Users with checkConfig enabled would be less informed that the switch is happening.
Edit: I've extended the info text of `lib.mkRemovedOptionModule` to also include that there is a switch to bird3.
