From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: memoize the API token in `syncthing-init`
Date: Mon, 31 Mar 2025 19:08:51 +0000
Message-ID: <394409.c2767154444@nixpkgs.nixlore.dev>
In-Reply-To: <394409@nixpkgs.nixlore.dev>
References: <394409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394409#issuecomment-2767154444
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, after a fair amount of hair pulling, I am realizing that the API key gets reset in the config when we `PUT` to `/rest/config/gui`, which is the root cause of the test failure.

The conclusion that I am reaching is that we should have a `guiAPIKeyPath` option the NixOS module, and then wrap the Syncthing binary (or some other mechanism?) to set `STGUIAPIKEY` with the content from the file.

When `STGUIAPIKEY` is set it can be used in lieu of the API key from the config see [`lib/config/guiconfiguration.go`](https://github.com/syncthing/syncthing/blob/629971687d18e909e347656530e2948f90592545/lib/config/guiconfiguration.go#L167).

I am going to stack this PR, #394406, and what I mentioned here together. Some explanations of the changes would probably be useful in the release notes for 25.05.
