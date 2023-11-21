From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Jitsi
Date: Tue, 21 Nov 2023 19:11:08 +0000
Message-ID: <268636.c1821522144@nixpkgs.nixlore.dev>
In-Reply-To: <268636@nixpkgs.nixlore.dev>
References: <268636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268636#issuecomment-1821522144
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With NixOS unstable, I was able to further pinpoint the issue...

It will NOT build when the nginx option is set to true (which is it's default) OR if the caddy option is set to true.

If both are set to false, then it will build just fine. But obviously, that doesn't work because Jitsi needs to be served over the web. 

Therefore, it seems something with connecting to the webserver feature in the module is preventing the whole Jitsi module from building.
