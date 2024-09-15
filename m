From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nheko: clean up
Date: Sun, 15 Sep 2024 13:04:16 +0000
Message-ID: <341831.c2351584809@nixpkgs.nixlore.dev>
In-Reply-To: <341831@nixpkgs.nixlore.dev>
References: <341831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341831#issuecomment-2351584809
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the Hydra override may also need to go in `release-python.nix`, although I’m not sure. I think we should split it into another PR, although I’ll emphasize again that I’m not at all opposed to it myself. (I just think that it might require more discussion from the security team and release managers than the rest of this PR, since AFAICT it’s applied very sparingly, and I wouldn’t want this otherwise‐uncontroversial PR to be held up by that, especially since it’s not specific to Nheko; see https://github.com/NixOS/nixpkgs/pull/233024, https://github.com/NixOS/nixpkgs/pull/273702, and https://github.com/NixOS/nixpkgs/pull/322068 for the last (and only?) time I know it was used.)

About the vulnerability message: I’d be open to ways to make it more accessible and less technical, but it is a difficult situation. The issues with libolm are highly controversial, with multiple security researchers, the Matrix.org libolm upstream, client developers, and Matrix fans all having wildly different and contradictory views about the topic. A lot of that was discussed in the original PR.

It’s been very unpleasant to deal with as a downstream, where my priority is making sure users are informed and warned about potential security vulnerabilities and maintenance issues in libraries they may be depending on for security and privacy, and it took a lot of work to write a message that was neutral and pointed to various resources on the topic, including the CVEs issued for the flaws, extensive descriptions of the problems in the code, and statements from upstream. I think we reached about as much consensus on it as any action on this topic could hope to gather.

The stress of dealing with remediating the situation and trying to find a way forward that would satisfy a large subset of parties, while the PR was being canvassed beyond the NixOS community, may have made me more snappy than I should have been in response to this one, especially if you hadn’t seen the full context of the prior discussion, so I’m sorry for that.

If we could make the message less technical and easier to understand for end users, I would appreciate and support that. But I found it very difficult to do more than neutrally describe a nuts‐and‐bolts overview, because interpreting it further risks making editorial statements on the matter that are inevitably going to be even more controversial than the message already is.

Hopefully the client ecosystem will move to vodozemac sooner rather than later and we won’t have to worry about it any more…
