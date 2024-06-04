From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.05 creates a new letsencrypt account and breaks CAA
Date: Tue, 04 Jun 2024 15:06:53 +0000
Message-ID: <316608.c2147775187@nixpkgs.nixlore.dev>
In-Reply-To: <316608@nixpkgs.nixlore.dev>
References: <316608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316608#issuecomment-2147775187
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the rate-limit issue is probably less of an issue in practise.

At the Flying Circus, there's a high likelihood we're going to be affected by this nonetheless, despite the head-of-line registration blocker setup you mentioned, @arianvp. We have several hundred machines that'll request a new account when rolling out 24.05.

> You can create a maximum of 10 [Accounts per IP Address](https://letsencrypt.org/docs/too-many-registrations-for-this-ip/) per 3 hours. You can create a maximum of 500 Accounts per IP Range within an IPv6 /48 per 3 hours.

https://letsencrypt.org/docs/rate-limits/

When having to fix this downstream, I'd probably adopt a state convergence activation script approach.
Alternatively, @stephank had proposed to re-allow `null` as the account URL again, which would allow getting back the previous account hash string. If we adopt this here in NixOS upstream, that's a decent solution as well.
