From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: add backdoor based on systemd-ssh-proxy & AF_VSOCK
Date: Mon, 12 May 2025 13:03:21 +0000
Message-ID: <392030.c2872481355@nixpkgs.nixlore.dev>
In-Reply-To: <392030@nixpkgs.nixlore.dev>
References: <392030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392030#issuecomment-2872481355
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I was a little too tired to spot it last evening, but: the vsock stuff only works when passing `/dev/vhost-vsock` into the sandbox.
See also #392117 on how to use this within the sandbox.

This is a debugging tool only. Considering that the `vsockOffset` option added in #405508 is something that's explicitly supposed to be set to a random value when needed and that you usually build your own driver (`driverInteractive`) for debugging, I'd argue that this is OK to only set on-demand. Or is there a case where it'd make sense to have it always active?

Anyways, I agree though that the error-message is bad and that this is not sufficiently documented. I guess I'll file a follow-up for this soon :)
