From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Sunset scripted initrd and scripted networking
Date: Thu, 25 Jun 2026 15:06:24 +0000
Message-ID: <287308.c4800845326@nixpkgs.nixlore.dev>
In-Reply-To: <287308@nixpkgs.nixlore.dev>
References: <287308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287308#issuecomment-4800845326
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Greetings from the SaltSprint! This is a report where we spend time on reviving this issue and making a plan and get commitment from some interested parties to work on it. I'm piggy-backing on this issue to ensure interested parties that weren't at the sprint get sufficient visibility. We tried coming up with a plan that could be moved to the description of this issue or make a new issue to replace this one.

# Requirements

There are multiple overlapping requirements that we tried to untangle and come up with a "unified" approach that can be executed as serial steps that will enable new capabilities over time, shift workloads towards alternatives and hopefully this is the way the scripted networking ends: not with a bang but a whimper.

The goals we want to get under one umbrella:

1. Make systemd-networkd (finally) the default backend.
2. Implementing an alternative network stack for users where systemd-networkd is not a good fit.
3. Getting rid of scripted networking.

I'm one of the founders of the Flying Circus and we've been on record for relying on scripted networking a lot (with some patches) and are reluctant to go down the systemd-networkd route for multiple reasons - including reliability, predictability, and others.

We investigated [ifstate](https://ifstate.net/2.4/) at the sprint which already has a NixOS module and resonates with us as an alternative to systemd-networkd from a data center / server side perspective. Also, the author is not directly a member of the NixOS community but has colleagues already working on the NixOS integration, so there's interest and potential from multiple parties here. Also, ifstate presents itself as a mature and active network config management suite and is also receptive to outside contributions.

Talking to people (like @arianvp) at the sprint there was a strong signal that `networking.*` is intended for users to declaring a baseline networking configuration that is independent of the network stack implementation. Having multiple actual implementations thus should be a goal when scripted networking is retired to keep this promise in the long term. This is in contrast to the stance on supporting only systemd as an init system.

# Step 1: NixOS 26.11 – cleanups and resuming work

* [ ] Introduce `networking.backend` as a proper option ("none", "systemd-networkd", "ifstate", "scripted") to select the networking stack implementation.
* [ ] (?) Mark `scripted-networking` as deprecated and announce removal in 28.11.
* [ ] (?) Mark `useNetworkd` as deprecated - review and clean up where it gets used.
* [ ] (?) Make `systemd-networkd` the default option. (See #10001)
* [ ] Introduce "ifstate" as a new backend that is basically a noop `task` module but manages `resolvconf` and allow using the ifstate module directly.
* [ ] Resume some light touch maintenance on scripted networking, upstream [Flying Circus patches](https://github.com/NixOS/nixpkgs/compare/nixos-26.05...flyingcircusio:nixpkgs:nixos-26.05) around interface renaming and some dependencies to reduce breakage and workload to focus work on upstream instead of downstream integration issues.
* [ ] Make interface renaming a supported option via `networking.interfaces.<foo>.permanentMacAddress` and provide scripted-networking and systemd-networkd integration.
* [ ] provide basic test cases for ifstate

# Step 2: NixOS 27.05

* [ ] establish a policy and go through open issues related to scripted networking and close them off and/or provide guidance where to direct it instead
* [ ] provide "shadow" mode for ifstate so scripted-networking can be enabled but an ifstate config can be generated and used to check whether ifstate agrees with the state achieved by scripted networking.
* [ ] start working on ifstate config generator from `networking.*` (XXX select use cases we want to support here)
* [ ] review systemd `network*` target unit integration for ifstate

# Step 3: NixOS 27.11

* [ ] more ifstate config generator

# Step 4: NixOS 28.05

* [ ] reach feature completeness for `networking.*` with ifstate

# Step 5: NixOS 28.11

* [ ] rip out scripted networking
