From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: new nixos-rebuild switch hang forever
Date: Tue, 05 Nov 2024 11:39:17 +0000
Message-ID: <353450.c2456943704@nixpkgs.nixlore.dev>
In-Reply-To: <353450@nixpkgs.nixlore.dev>
References: <353450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353450#issuecomment-2456943704
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some help from @Aleksanaa , I've found my culprit. Thanks.

Troubleshoot steps:
Run `systemctl`, I've found tailscaled-autoconnect.service with a dot. Tailscale failed to register due to key expires. After I disabled tailscale service, switch can complete without hanging anymore.

However, I remember clearly that tailscaled-autoconnect just a oneshot service expected to fail. I've had previous failure with that tailscale registering as well, but that shall not block the whole system switch to hang. Previously, I remember clearly that on first system switch would correctly report service failure and continue without hanging forever. Then on every following switch, it will not bugged by that one-shot failure and continue switch without any problem.

Now with that one failure service, only the first system switch complain and switch correctly, but I do not expect system switch afterwards to hang forever due to that service, also there's no error or any helpful information to tell me why it hangs this case. 

cc @Frontear @jmbaur
