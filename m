From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-resolved: add RFC6762 (MuilticastDNS) support
Date: Sun, 20 Apr 2025 07:41:55 +0000
Message-ID: <399101.c2817045271@nixpkgs.nixlore.dev>
In-Reply-To: <399101@nixpkgs.nixlore.dev>
References: <399101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399101#issuecomment-2817045271
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm totally with you about nix [RFC42 style freeform options](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md). The core about nix RFC42 is:

-> Summary: Part1: Structural settings instead of stringly extraConfig

What you suggest is using extraConfig string constructs - the opposite of RFC42.

The problem: 
- we have a as-is situation: we support (misleading) legacy LLMR (2007) config instead modern MulticastDNS (iot devices,...) 
- the default is to just switch on MulticastDNS by default (bad security practice) an provide only a knob to switch of LLMR

I'm 100% with you about the ideal target situation via RFC42 here!
I'm totally in to re-design for RFC42 compliance here and can provide a proper PR!

But RFC42 compliance wont be archived without a bad api/configuration break. 
And I expect some resistance and years of discussions without progress on the core issue.

So my approach was make the best of the current as-is situation and make an incremental approach to fix the situation and adapt nixos to the 2025 reality here. 

Why?
- b/c parsing, add, remove hierarchical options via extaConfig sed/string replacements downstream is a pain!
- most people looking for MulticastDNS (security) may end up at the misleading and outdated LLMR option 
- the current situation is confusing and misleading if you are not a dns/network/infrastructure specialist

So, I would propose two steps to fix this, and avoid making NO progress at all (as so often).
a) add a quick-fix for broken as-is situation, target 25.05 as proposed here
b) discuss RFC42 compliance for target 25.11 with a second PR (may need longer/broader community discussion)
