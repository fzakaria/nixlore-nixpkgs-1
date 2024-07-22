From: "JustTNE" <JustTNE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Option to allow containers to bind to specific interfaces
Date: Mon, 22 Jul 2024 01:37:35 +0000
Message-ID: <328812.c2241885624@nixpkgs.nixlore.dev>
In-Reply-To: <328812@nixpkgs.nixlore.dev>
References: <328812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328812#issuecomment-2241885624
X-GitHub-Login: JustTNE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't suggest you change anything about the nat stuff right now, I have an open pull request that makes major changes and introduces more tests to nat here: #277016

If you have a test case for NAT that isn't being tested here that should work, please let me know and I'll add them to the PR.

> Do you have an example of binding a port to 127.0.0.1?

I don't think you can do that directly using NAT honestly. What you *can* do is directly access the service through the bridge interface's address. If you do port forward and use `loopbackIPs then you can also make a connection from the server to its own public IP to access services behind NAT like that. You would need a custom iptables/nftables rule to allow 127.0.0.1 directly though.
