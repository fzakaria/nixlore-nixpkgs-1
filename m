From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Thu, 09 Jan 2025 23:38:11 +0000
Message-ID: <372170.c2581453418@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2581453418
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps `systemServices` is sufficiently distinct?

Adding any extra words is probably a net negative.

Explaining extra words
### System

It's the place where service modules are connected to the system (as in e.g. `systemd --system`).
Perhaps this term could be replaced, but I can't think of a synonym for "system services" that is nearly as good.
_Host_ comes close, but that gets weird with VMs or "hosting a configuration" in the sense of it being deployed onto something.

### Module

Putting the word _module_ or _modular_ in there would be wrong, because that option is where the modules are _consumed_ and turned into a concrete configuration, such that the modules become irrelevant.
For example, this would be valid naming:
```nix
{ serviceModules, ... }:
{
  systemServices.etcd = { imports = [ serviceModules.etcd ]; };
}
```
### Portable

_Portability_ is similarly irrelevant, because it is a property of a module, and it is not even a required property for these services.

### NixOS

Putting _NixOS_ in the name, besides being redundant, would seem to imply that the modules are not portable, which is also not necessarily the case. (though I did shift the goalposts a bit for that second argument)

An intriguing thought is that "subsystem" could replace "service", which seems appropriate when these things encompass more than a process and its execution settings, while also giving space for multiple services to exist within it.
However, "subsystem" hardly gives any intuition for what the feature is for, and the "system" part of "subsystem" conflicts with the system _role_ of these services.
It also reminds me that a current flaw is that `process` is required, even if you want to just compose a "subsystem" from multiple services instead of a custom process. I guess a `nullOr submodule` would fix that.
