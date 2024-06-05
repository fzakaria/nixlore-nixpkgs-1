From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scrutiny tries to start before influxdb has started
Date: Wed, 05 Jun 2024 13:01:51 +0000
Message-ID: <317017.c2149817676@nixpkgs.nixlore.dev>
In-Reply-To: <317017@nixpkgs.nixlore.dev>
References: <317017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317017#issuecomment-2149817676
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally scrutiny would be somewhat more robust to not have issues starting when the db isn't up yet. 

But there's also an issue with the influxdb service itself not properly notifying when its external endpoints are up - currently the service uses the `simple` type, which is clearly wrong. See https://github.com/influxdata/influxdb/pull/21850 for a related upstream fix in the past (though they've since removed the service file upstream). Of course I'm not suggesting we simply use that script directly, as it caused other issues - see https://github.com/influxdata/influxdb/issues/21967.
