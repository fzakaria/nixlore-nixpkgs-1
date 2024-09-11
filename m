From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Wed, 11 Sep 2024 15:14:49 +0000
Message-ID: <322400.c2343962234@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2343962234
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are they being executed @leoperegrino? Please open a new issue as we are mixing a ton of different and potentially unrelated things here.

If it was a race condition due to the CDI spec not being available, the error would read "unresolvable CDI devices":

```
❯ docker run -it --rm --device=this-vendor.com/does-not-exist-at=all ubuntu:latest
docker: Error response from daemon: CDI device injection failed: unresolvable CDI devices this-vendor.com/does-not-exist-exist-at=all.
```
