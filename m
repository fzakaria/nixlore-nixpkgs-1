From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Thu, 26 Oct 2023 09:32:14 +0000
Message-ID: <263462.r1699120900@nixpkgs.nixlore.dev>
In-Reply-To: <263462@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#pullrequestreview-1699120900
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really cool, but I think this needs to distinguish between general appliances and virtual appliances. I'll have some more thoughts regarding the distinction, but first I'll lazily quote Wikipedia [Software appliance](https://en.wikipedia.org/wiki/Software_appliance):

> A software appliance is a [software application](https://en.wikipedia.org/wiki/Application_software) combined with [just enough operating system (JeOS)](https://en.wikipedia.org/wiki/Just_enough_operating_system) to run optimally on industry-standard hardware (typically a [server](https://en.wikipedia.org/wiki/Server_(computing)#Hardware)) or in a [virtual machine](https://en.wikipedia.org/wiki/Virtual_machine).

This PR elaborates what is _just enough_, and it seems to get it right for virtual appliances. However, for a hardware appliance you probably want to have more drivers and some upgrade mechanism.

By default the upgrade mechanism should probably be SSH + Nix _store_. Emphasis on store because it only has to work for `root`, and does not have to come with an interpreter.
