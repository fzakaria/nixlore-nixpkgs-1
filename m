From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow Nginx w/ ACME certs & only proxyprotocol listeners
Date: Thu, 05 Jun 2025 21:35:04 +0000
Message-ID: <414331.c2946375785@nixpkgs.nixlore.dev>
In-Reply-To: <414331@nixpkgs.nixlore.dev>
References: <414331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414331#issuecomment-2946375785
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you only have a PROXY protocol listener, you do not have an HTTP listener. Let's Encrypt or ACME cannot send a PROXY protocol frame to perform the various verifications. So this all relies upon the fact that you setupped something that will initiate a PROXY connection and is in front of the ACME CA server, this module cannot know you did that.

This is probably a very advanced usecase where you have a bunch of NGINX and they never listen over HTTP but also are not exposed on Internet publicly, or if they are, they are firewalled to only respond to certain ranges, because PROXY protocol is a trusted listen interface.

I personally don't care if the assert is loosened towards this, but you should verify that you do not break any NixOS test in the process by doing so. 

I believe the predicament here is similar to the QEMU virtualization framework one, this module mixes high level and low level concerns in the same interface, the right way to fix all of this mess is to split up into two modules and let advanced users opt-in the low-level module if they need such advanced usecases while the 99 % happy path can go via the high level module.
