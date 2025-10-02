From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Thu, 02 Oct 2025 07:42:37 +0000
Message-ID: <421125.c3359649389@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3359649389
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, stuff in meta does not end up in a .drv.  That might change, but it's far from certain.  It sounds like having this in meta is only beneficial if that does change.  We might well end up adding a pURL implementation but _never_ end up including meta attributes in .drv files.  I think the approach here needs to be justified as the right thing to do based on how Nixpkgs currently works, not how it might work in future if another controversial change eventually gets accepted.  (Alternatively, you could of course try to get that change through first, and then the reality in which we'd be evaluating this one would be different.)

> > question: @sternenseemann Can you please come up with a concrete proposal how vulnerabilities like https://nvd.nist.gov/vuln/detail/CVE-2025-8714 should get detected (without CPE / pURL) and what you propose in order to solve the reverse engineer problems outlined above? Or would you agree that the purl approach in this PR solves actual problems (or parts of it) and is reasonable with the provided information above?
> 
> Aren't you saying that the problem is that the vulnerability data _lacks_ CPE info, allowing one to easily match this vulnerability? How would this meta data help us if the vulnerability report doesn't contain it? Why isn't conventional matching on package name and version connecting the dots with something as pedestrian as postgresql? You'll have to explain that to me.

I'm a bit confused by this too.  Can you explain how having pURL would help in the specific case of that vulnerability?  Is there a pURL attached to the CVE metadata, that just isn't displayed on that NIST page?
