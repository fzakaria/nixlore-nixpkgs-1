From: "RoyalOughtness" <RoyalOughtness@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Trivalent Browser (previously known as hardened-chromium)
Date: Tue, 24 Jun 2025 21:06:59 +0000
Message-ID: <352131.c3001862844@nixpkgs.nixlore.dev>
In-Reply-To: <352131@nixpkgs.nixlore.dev>
References: <352131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352131#issuecomment-3001862844
X-GitHub-Login: RoyalOughtness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@surfaceflinger I'm not sure where you got this information... 😅 

> Executable should be wrapped with hardened_malloc preloaded

It's the opposite, you want to prevent it from being preloaded like Trivalent [does](https://github.com/secureblue/Trivalent/blob/live/build/trivalent.sh#L67). Chromium has its own allocator.

> It should be integrated inside security.chromiumSuidSandbox because Trivalent is meant to use SUID sandbox on secureblue.

The opposite. Trivalent does **not** use the suid sandbox on secureblue. We remove suid from much as possible and our images will be going suidless once Polkit 127 ships and drops their dependency on suid. 

Trivalent uses the namespace layer-1 sandbox. It's granted an exemption to our unconfined user namespaces SELinux [restriction](https://github.com/secureblue/secureblue/tree/live/files/scripts/selinux/user_namespace) via our policy to [confine Trivalent](https://github.com/secureblue/secureblue/blob/live/files/scripts/selinux/trivalent/trivalent.te).
