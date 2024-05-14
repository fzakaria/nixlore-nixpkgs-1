From: "khaled" <khaled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: fails to start at aarch64-linux
Date: Tue, 14 May 2024 20:16:11 +0000
Message-ID: <295363.c2111067083@nixpkgs.nixlore.dev>
In-Reply-To: <295363@nixpkgs.nixlore.dev>
References: <295363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295363#issuecomment-2111067083
X-GitHub-Login: khaled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj 

> Why K3s tests for `aarch64-linux` aren't failing in nixpkgs?
> 

I adapted the single-node test to my flake (using `nixosTest`) and ran it , and it actually passes.  But, I see the iptables-restore error message scroll by in the logs as the test runs.  I don't see the same error in [the latest hydra run](https://cache.nixos.org/log/1dx7cjjfz0iampnak4jr34v8csw1jgsk-vm-test-run-k3s-1.29.4%2Bk3s1-single-node.drv), however.

> I have just executed your test (k3s-aarch64 repository) on a Raspberry Pi 4 and I cannot reproduce issue.
> 
> I don't see a special configuration in my Raspberry Pi 4 host system to justify the difference.
> 
> Maybe there is a difference in how your host system (that is Darwin based) that is affecting things? Can you test it in some non-Darwin hosted Linux, instead?
> 
> Maybe a VM from cloud?

There could be a difference in the host.  Or it could have something to do with the way qemu runs on apple silicon?  I've tried this on multiple apple silicon macs and it fails.  It works just fine on x86_64-darwin machines.  I specifically need to run these VMs on Darwin, so, unfortunately even if it works on a non-Darwin machine, its not too useful to me :(

BTW, thanks for putting effort into this!
