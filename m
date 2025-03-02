From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy: increase priority of networking.nameservers
Date: Sun, 02 Mar 2025 14:59:30 +0000
Message-ID: <377577.c2692770167@nixpkgs.nixlore.dev>
In-Reply-To: <377577@nixpkgs.nixlore.dev>
References: <377577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377577#issuecomment-2692770167
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Raising the priority here is troublesome when users actually want to set the value themselves. For example, if I want dnscrypt-proxy2 to also listen to IPv6 localhost address, I'll need to use `networking.nameservers = [ "::1" ]` (the IPv4 127.0.0.1 feels left out), or if the listen address is on another interface, it'll require further increasing the priority with something like lib.mkForce in my configuration (which will mess up other modules).

> If we remove it, I see many users wondering why dnscrypt2-proxy is not used.

dnscrypt-proxy2 service is enabled and started as the consequence, so I'd argue that this statement isn't valid. The same can be said about `services.stubby`, `services.unbound` or `services.dnsmasq`, which don't touch `networking.nameservers` by default.
