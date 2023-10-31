From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hylafaxplus: fix with new `libtiff_4_5`
Date: Tue, 31 Oct 2023 16:12:38 +0000
Message-ID: <264226.c1787538684@nixpkgs.nixlore.dev>
In-Reply-To: <264226@nixpkgs.nixlore.dev>
References: <264226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264226#issuecomment-1787538684
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### CVEs

> But I can't see how those CVE numbers lead to the patches you're pulling.

The search was complicated and I didn't make notes (and thereby accidentally switched CVE numbers, see below).  But I was able to reconstruct what I was doing:

*   From looking at https://www.cvedetails.com/vulnerability-list/vendor_id-2224/Libtiff.htm , these are the only two CVEs (currently) known against libtiff 4.5.1.

For each CVE link in https://github.com/NixOS/nixpkgs/pull/261791#issuecomment-1768177356 I did this (I'm sorry if this is now too much details -- but better than too few):

*   follow the CVE link
*   follow the bugzilla.redhat.com link on the CVE info page
*   the bug has exactly one entry in its list of duplicate bug entries: follow the link, to another bug bugzilla.redhat.com
*   follow the link in comment number 3 to an issue/ticket in libtiff's gitlab project
*   there is a list of merge requests, with only one accepted merge request: follow the link to that one
*   the merge request has one commit

I have added those commits as patches to `libtiff_4_5`.

Thanks to your question and my reconstructing this path of links, I discovered that I have accidentally switched CVE numbers in my `fetchpatch` invocations.  I have fixed this and pushed a new version.


### NixOS 23.05

> Could you point to how you identified the CVEs' corresponding patches? It's not obvious to me, and it would be nice to have them in 23.05.

I will prepare a pull request for `staging-23.05` and put it in draft mode, so we can first sort out remaining issues here. I hope that's OK.


### Hydra builds

From what I see when looking at other packages with `knownVulnerabilities`, Hydra apparently won't build them.  This is a bit unfortunate as users of HylaFAX+ (like myself) will need to build `libtiff_4_5` and `hylafaxplus` locally, with corresponding CPU usage.  It also prevents me from following hydra build reports to discover problems with the package early (I'm using the stable channels for my machines).

Do you see any way to include a warning about possible vulnerabilities without stopping hydra builds?
