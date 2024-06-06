From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: using tailscale vpn option fails
Date: Thu, 06 Jun 2024 12:29:50 +0000
Message-ID: <317223.c2152287606@nixpkgs.nixlore.dev>
In-Reply-To: <317223@nixpkgs.nixlore.dev>
References: <317223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317223#issuecomment-2152287606
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting the issue and workarounds you found!

Adding bash as a runtime dependency of k3s makes sense to me, happy to review/approve a PR for that!

I think the "tailscale in the k8s service path" being the user's responsibility is fine, and if we ever add a specific module option for tailscale, that could add it automatically.

I'd rather not pull in the tailscale binary by default for everyone if we can avoid it, and having the user add it to the service path themselves seems like a decent compromise there.
