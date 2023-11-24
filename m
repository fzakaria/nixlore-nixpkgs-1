From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Fri, 24 Nov 2023 23:52:51 +0000
Message-ID: <265857.c1826147520@nixpkgs.nixlore.dev>
In-Reply-To: <265857@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#issuecomment-1826147520
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `stateVersion` is anything less than `24.05`, the default database user stays `kemal` to not break compatibility with externally provisioned databases. For automatically provisioned databases the assertion is triggered to prompt users to manually set the database user to `invidious` which will then create the new user in postgres and change the owner of the database to the new user. I think this should be enough to not break compatibility.
