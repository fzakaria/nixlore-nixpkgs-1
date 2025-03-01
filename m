From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: increase dbus timeout to 10s
Date: Sat, 01 Mar 2025 18:35:11 +0000
Message-ID: <385997.c2692358695@nixpkgs.nixlore.dev>
In-Reply-To: <385997@nixpkgs.nixlore.dev>
References: <385997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385997#issuecomment-2692358695
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just for my own understanding; this is not the timeout for waiting for units to start but some communication timeout?
> 
> Because when you pull in a one shot unit that takes 10 minutes to complete; the old `switch-to-configuration.pl` would wait until that one shot finished AFAIK. 
> 
> If we're only waiting for max 10 second that sounds wrong to me.   But if this doesn't influence the blocking on wait but is something else then this looks good

Correct! This is for dbus communication only. For units we wait until the job we submitted via the systemd dbus API has been completed, which is what systemctl does.
