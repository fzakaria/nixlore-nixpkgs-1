From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guidelines / Recommendations for when to configure nginx in a service module?
Date: Wed, 13 Aug 2025 15:07:42 +0000
Message-ID: <277723.c3184316431@nixpkgs.nixlore.dev>
In-Reply-To: <277723@nixpkgs.nixlore.dev>
References: <277723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277723#issuecomment-3184316431
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If rewriting the nginx module is out of scope, then I would lean towards modules doing *less*, and letting the users define their own patterns. This will result in less "out of the box" experience, but through clear module documentation (suggested headers, etc), that pain can be alleviated. 

That is: not providing any nginx config at all, unless they have a "good reason", which is identified on a per-case basis criteria which can include:

- particularly complicated setup: synapse workers
- clear guidance from upstream: nextcloud

However I'm not particularly happy with what that means for your "plan" php applications that, as mentioned, have a tricky but small set of nginx + phpfpm config to get right (example [davis](https://search.nixos.org/options?channel=25.05&show=services.davis.hostname&from=0&size=50&sort=relevance&type=packages&query=davis)).
