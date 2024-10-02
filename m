From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: add systemd slices for related services
Date: Wed, 02 Oct 2024 11:01:14 +0000
Message-ID: <279915.c2388367735@nixpkgs.nixlore.dev>
In-Reply-To: <279915@nixpkgs.nixlore.dev>
References: <279915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279915#issuecomment-2388367735
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you know the value of the Slice attribute of the various paperless services already have a prefix of paperless-, you can interpret my comment as a request to define the Slice value in the module for all of the services [...]

I might just be dense, but I still don't understand what change you are asking for. All of the 4 paperless services now has `Slice = system-paperless.slice`, with the `system-` prefix ensuring that the `paperless` slice is part of the slice containing all systemwide services. It would be great if you could provide an example of the exact change you are asking for. What do you want the contents of `systemd.services.paperless-web.serviceConfig.Slice` to be?

> I would like to see such Slice values defined to not be surprised. I think people which are not systems experts should also quickly be able to understand what's happening.

I'd be happy to document the approach with both how's and why's around slices and resource control. I can especially see how the `system-` prefix in particular could be confusing, as we have already had a hiccup with `phpfpm`. But I'm not really able to pinpoint the other points of confusion, apart from never having seen slices before maybe? Is there anything we should do differently to make things more inherently clear in the config?
