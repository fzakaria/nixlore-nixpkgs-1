From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow Nginx w/ ACME certs & only proxyprotocol listeners
Date: Fri, 06 Jun 2025 15:22:50 +0000
Message-ID: <414331.c2949596946@nixpkgs.nixlore.dev>
In-Reply-To: <414331@nixpkgs.nixlore.dev>
References: <414331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414331#issuecomment-2949596946
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I personally don't care if the assert is loosened towards this, but you should verify that you do not break any NixOS test in the process by doing so.
> 
> I'm not really familiar with the NixOS tests... is running them locally viable or can/should I rely on ofborg for that?

Yep; you can run them locally, there's docs around to explain how to do so.

> > I believe the predicament here is similar to the QEMU virtualization framework one, this module mixes high level and low level concerns in the same interface, the right way to fix all of this mess is to split up into two modules and let advanced users opt-in the low-level module if they need such advanced usecases while the 99 % happy path can go via the high level module.
> 
> I do like the sound of that... personally, the first thing that comes to mind is something like a `settings`-style option to allow users lower-level 'access' to the config file

Yep, but this is a massive efforts and is not probably going to happen any time soon.
