From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: fix X-Forwarded-Server
Date: Tue, 03 Dec 2024 13:08:47 +0000
Message-ID: <356799.r2475635839@nixpkgs.nixlore.dev>
In-Reply-To: <356799@nixpkgs.nixlore.dev>
References: <356799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356799#pullrequestreview-2475635839
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to get this right this time around, I did a bit of research. There seems to be no real "standard" or convention for `X-Forwarded-Server` like there is for `X-Forwarded-Host`. Most sites I found claim `X-Forwarded-Server` should be the hostname of the proxy - but fail to indicate if this should be its primary FQDN (i.e. what the `hostname -f` command returns) or, like this PR does, the primary hostname of the virtual host where the proxy and this reverse proxy configuration can be reached.

While I think this change provides a better experience than just sending the same information as `X-Forwarded-Host`, I'm not sure if the change is 100% correct and if users are expecting `$server_name` or `$hostname`. Either way, this change definitely needs a mention in the release notes.
