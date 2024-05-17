From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Forgejo: Can't use SECRET_URIs
Date: Fri, 17 May 2024 22:02:52 +0000
Message-ID: <262802.c2118432415@nixpkgs.nixlore.dev>
In-Reply-To: <262802@nixpkgs.nixlore.dev>
References: <262802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262802#issuecomment-2118432415
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, depending on how you use `nix-sops`, your issue could be resolved using the #312523.

It's still not really intended to be used that way (`lib.mkForce`) but it should work as long as the secret is readable by `forgejo`/`cfg.user`.

The secrets are read by systemd (`root`), but the sidecar bootstrap service runs as `forgejo` and wants to check whether those automatically bootstrapped secret exist first (to bootstrap them if necessary). 

We could fix that though. If there is need.

But as mentioned one of the commit messages: Overriding the bootstrapped secrets is now "more possible than before".

That secret bootstrap unit could be adjusted to run as `root` without any issues.

I personally still don't get why you would want to override those automatically bootstrapped secrets, since they are state in `/var/lib/forgejo` just like your git repositories, uploads, etc., but oh well.

Let me know what you think :)
