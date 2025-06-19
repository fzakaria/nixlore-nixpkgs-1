From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add generateHostKeys setting
Date: Thu, 19 Jun 2025 20:12:04 +0000
Message-ID: <418136.c2989073043@nixpkgs.nixlore.dev>
In-Reply-To: <418136@nixpkgs.nixlore.dev>
References: <418136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418136#issuecomment-2989073043
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Personally, I use these keys when I want to have systemd units that connect over SSH as a client to some other system. I could well believe there are other use cases, too.
> 
> You mean when running as superuser? Otherwise it doesn't make a lot of sense since normal users would probably just use a dedicated SSH keypair for that.

Yes, exactly that. I could clearly have separate keys in `/root/.ssh`, but generating those keys is essentially the same problem: if I want them generated automatically, I'd need to write the code for that, when there's code right here for generating SSH keys for use by system automated processes.
