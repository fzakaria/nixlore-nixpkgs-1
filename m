From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hardware/undervolt: Fix several issues
Date: Thu, 20 Jun 2024 15:21:08 +0000
Message-ID: <320288.c2180966846@nixpkgs.nixlore.dev>
In-Reply-To: <320288@nixpkgs.nixlore.dev>
References: <320288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320288#issuecomment-2180966846
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think it is better to use [assetions](https://nixos.org/manual/nixos/unstable/#sec-assertions-assetions) than mkIf.
> 
> Could you provide a rationale? 

The semantics of `services.foo.enable = true` is to **run** the **service**.  For example, you can tell that from the description of `services.undervolt.enable`: `Whether to enable Undervolting service for Intel CPUs`.  The *service* means some systemd services together with some related system configurations.

So when a user sets `services.foo.enable = true`, he expects some services to run.  If, for some reason, the services fail to run, the NixOS module ideally should give the user clear signals, such as eval-time errors which is "compile-time error" in your words.  And assertions are a perfect fit for this.

> I'm not opposed to it, but my rationale for using `mkIf` is twofold:
> 
> 1. It simplifies configuration for multiple machines

I do not follow. Could you give a real-live example?

> 2. The expected result of enabling the undervolt service with no arguments is nothing, not a compile-time error

As I said above, an eval-time error is the expected result in this case.  Hiding the fact that the service is not run even if `services.undervolt.enable = true` is a very bad behavior and is against the convention. 

What you want sounds like a new option `services.undervolt.runIfPossible`, which I do not think is a good idea.  Just do not enable `services.undervolt.enable` if you do not want to run the service.
