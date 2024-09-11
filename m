From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: add options for defining chains and flowtables
Date: Wed, 11 Sep 2024 07:12:39 +0000
Message-ID: <297871.c2342840260@nixpkgs.nixlore.dev>
In-Reply-To: <297871@nixpkgs.nixlore.dev>
References: <297871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297871#issuecomment-2342840260
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All right, so structured options for configuring the firewall are very cool from a user perspective, however
you've had to add a lot of code with a huge maintanance burder. What I mean is, someone will have to 
keep this in sync with upstream; any kernel/nftables update will have the potential to break the firewall in unpredictable ways. This will at least require extensive testing to catch possible issues, plus someone to actually fix the issues. Will this be you?

This is more subjective, but another problem is that the way you write the rules deviates considerably from the nftables syntax. So, this will be more like an advanced nftables *frontend*, but it will not replace the stringly-typed `networking.nftables.ruleset` option, which users familiar with nftables may prefer.

I really don't mean to discourage you, but I don't think these changes are worth the associated costs. With a much smaller scope, I could see something like this extending the `networking.firewall` module with a mean to write slightly more complex rules that just opening ports; bringing in the full nftables into NixOS however doesn't seem like a good idea to me.
