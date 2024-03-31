From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Sun, 31 Mar 2024 00:29:38 +0000
Message-ID: <298388.r1970066772@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#pullrequestreview-1970066772
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR is really interesting, thanks.

### Review result summary

I have reviewed your changes as well as the referenced patches, so I have no concerns about testing this on my own machine.

My comments are mostly about
* smaller issues in the code,
* a need for explanation on some specifics in the code and
* questions about the origin of some of the patches.

This looks like quite a big change to me, which should get as much testing as possible before it gets merged. I will start running these changes on my system as soon as I can.

### My view on where these changes are taking us

ROCm only runs on GPUs they do verification on, and personally I think it makes sense for nixpkgs to merge something like this and distribute a version of ROCm which supports a wider range of devices.

It seems like this means we have to carry the changes from upstream that this introduces forward and adapt them for new generations of GPUs, which is a maintenance burden.
With this kind of thing it would be great if there was as little duplicated effort between distributions as possible. It should be doable for people updating ROCm in the future to update this.

Overall I think it would be great if we end up merging this.

### Questions

I have a few more questions that I did not think fit the review comment format:

1. Do you want to upstream this?
2. Is something like this is likely to land upstream?
3. Who else is carrying or planning to carry these patches? Solus?
4. Do these changes cover all of ROCm?
5. Is `composable_kernel` affected by these changes (since that project also seems to build a lot of things per ISA)? How?
