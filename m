From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove titanium, titaniumenv, and titanium-alloy
Date: Tue, 10 Dec 2024 08:55:04 +0000
Message-ID: <363755.rc1877625294@nixpkgs.nixlore.dev>
In-Reply-To: <363755.patch.1a541c0feef0@nixpkgs.nixlore.dev>
References: <363755@nixpkgs.nixlore.dev> <363755.patch.1a541c0feef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363755#discussion_r1877625294
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -3724,15 +3724,6 @@
> [...]
> -    "index.html#titanium"
> -  ],
> -  "building-a-titanium-app": [
> -    "index.html#building-a-titanium-app"
> -  ],
> -  "emulating-or-simulating-the-app": [
> -    "index.html#emulating-or-simulating-the-app"
> -  ],

So *actually* the point of these redirect mappings is to redirect what moved around. In case we're deleting identifiers, those locations should redirect to a tombstone, such as the release notes explaining what happened. 

Therefore just deleting the mappings is very much undesireable -- how else are users supposed to find out what happened when their bookmark or some link they followed gets them nowhere? We already had two decades of manually searching for keywords, let's put an end to this.

Now the problem is that for some, to me inexplicable, reason we're lumping together Nixpkgs and NixOS release notes. The way nixos-render-docs is built and used we (rightfully) can't check validity of items in an entirely different document. So there's no clean way out of this for the time being.

IMHO the correct thing to do is open a release notes section for Nixpkgs, import it from the NixOS manual for completeness, and eventually enforce its use via documentation rendering tools. 

(@hsjobeki @erictapen cf. systemic confusion around the semantics of objects of interest and component boundaries)
