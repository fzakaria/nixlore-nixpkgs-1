From: "stevelr" <stevelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: fix startup failure
Date: Thu, 05 Dec 2024 23:25:02 +0000
Message-ID: <362218.c2521710848@nixpkgs.nixlore.dev>
In-Reply-To: <362218@nixpkgs.nixlore.dev>
References: <362218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362218#issuecomment-2521710848
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I still don't understand is why the previous code
worked for others. Does everyone else use the `--insecure` flag
and/or an instance url with http (not https)?

If I run the curl check, without `--cacert`, from the command line,
on the same host as the kanidm service, during the first 30 seconds,
it receives the correct status. The certs are valid (from LetsEncrypt).
The flag seems to be needed only when the health check runs under systemd.

I tried adding `/etc/ssl` to `defaultserviceConfig.BindReadOnlyPaths`,
but without the `--cacert` curl flag, it still fails.
