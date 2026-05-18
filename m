From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emergency mode needs to provide network access
Date: Mon, 18 May 2026 22:37:55 +0000
Message-ID: <295773.c4482867651@nixpkgs.nixlore.dev>
In-Reply-To: <295773@nixpkgs.nixlore.dev>
References: <295773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295773#issuecomment-4482867651
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got into this situation by nix-gc eagerly cleaning up my working generation while I booted into a newer one that had some misconfiguration. 

> Editing /etc/fstab isn't an option either,

What you _can_ do is, `cat  /etc/fstab > tmp-fstab` file in the emergency shell, `rm /etc/fstab`, edit 'tmp-fstab' and finally 'mv tmp-fstab /etc/fstab`. 

Just exiting the emergency shell after I removed the offending drive got me a running system again.
