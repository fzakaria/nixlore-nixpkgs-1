From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 31 Jan 2025 15:52:41 +0000
Message-ID: <372170.c2627671675@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2627671675
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we have to reverse-order things by complexity. 

I was objecting to making a prerequisite something that will take quite a lot of time to get right, honestly!

> It seems that you're trying to impose RFC 78 as a requirement

On config, I think guidelines not code — if you say «please put RFC42 settings under attribute set named X and generated config files under a set named Y», I honestly think it would be perfect! (Then see how it works out)

I do not want to impose names, I would pick configOptions and configFiles, but no real opinion. 

If you are fine with these names (or tell me your preference), I will PR the documentation line towards your branch.

> That was over 3 years ago and nobody come back to that thread to report their findings.

Because the real goal of RFC78 was opposed enough to be considered blocked. The real goal of RFC78 was to figure out a way to layer module system use properly with the low level free of it both in packages and in services, in a way that is still acceptable for NixOS use. As I said there, figuring out the proposed part in terms of module system would take learning the internal-ish parts of the module system, and module system is one of the reasons I prefer to nix-build my bootscripts from a handwritten template rather than use NixOS proper.

I am not trying to steer anything towards RFC78's goal, but I remember how painful some overrides were back when I was using NixOS.

(This will make it easier on non-NixOS not to ignore services while updating a package in Nixpkgs in any case, of course)
