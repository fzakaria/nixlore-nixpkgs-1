From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: mark as known vulnerable
Date: Sun, 06 Oct 2024 11:54:05 +0000
Message-ID: <346797.r2350515803@nixpkgs.nixlore.dev>
In-Reply-To: <346797@nixpkgs.nixlore.dev>
References: <346797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346797#pullrequestreview-2350515803
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> However, the problem I see is that because upstream is gone, there is also no responsible disclosure process anymore. This means that whenever a vulnerability is actually discovered, the only way to make others aware of it is to shout into the wind, which I view as highly problematic.

While responsible disclosure is obviously preferable, it doesn't really make a difference to us as a distro. We mark packages as vulnerable as soon as we know about the vulns; whether they were disclosed responsibly or not.

> at least for myself I can say I would like to know whether I'm installing something that receives no upstream development at all

That's a valid concern but that's not what knownVulns is for. If you'd like that to be tracked, please help push the implementation of [RFC 127](https://github.com/NixOS/rfcs/pull/127) forward which defines the "deprecated" problem for this exact case.

***

I concur with @emilazy that this isn't really the same case as what we'd usually pre-emptively set knownVulnerabilities for.

Game console emulators generally do not make any security guarantees that could possibly be broken by a vuln. They do not promise isolation from the host; they're a compatibility layer, not a security barrier. You wouldn't mark WINE as vulnerable because it's possible to run Windows malware using it either.

I don't think it's warranted to set a known vuln due to deprecation.
