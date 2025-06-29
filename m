From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow Nginx w/ ACME certs & only proxyprotocol listeners
Date: Sun, 29 Jun 2025 09:52:50 +0000
Message-ID: <414331.c3016502830@nixpkgs.nixlore.dev>
In-Reply-To: <414331@nixpkgs.nixlore.dev>
References: <414331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414331#issuecomment-3016502830
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same situation here - I have an Nginx that's entirely behind another one which just has stream config...

> I don't know, if this would break the http challenge of acme, because the first nginx provides the proxy frame for the second one.

been running this change ever since I opened the PR & never had a problem with the ACME HTTP challenge

and yes, the first nginx proxies requests using PROXYPROTOCOL, the second nginx just unpacks them before processing the contents as HTTP

> So it would be great, if there would be a way to "override" the assert block.

if you don't want to wait for this to land in unstable, you can add my branch as an input to your flake (assuming you use them) & import the module from there

check my config if you want an example: https://app.radicle.xyz/nodes/git.jappie.dev/rad:z4HEZGDPknT12W4fuXc6wM3HtYTf2/commits/fe4528dfb36fb3e3a152c5c7f81768016fabbe21
