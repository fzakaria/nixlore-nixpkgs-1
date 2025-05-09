From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: allow assigning other vsock number ranges
Date: Fri, 09 May 2025 10:35:55 +0000
Message-ID: <405508.c2866049060@nixpkgs.nixlore.dev>
In-Reply-To: <405508@nixpkgs.nixlore.dev>
References: <405508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405508#issuecomment-2866049060
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about this, too, but it of course has time after merging the feature itself and then improve this as an increment. 

what do you think about setting an env variable that might be picked up by the test driver like it already does with network numbers?
this way we could the driver at runtime find out what port numbers might be good and inject them via env vars into the run-vm-scripts and know for certain. this way we wouldnt implicitly encode the local index after the offset based on the order in the machines list...

although... if i think about it we would pay that with extra complexity that probably no one really needs. a helpful error message that says "plz set the offset differently" might be perfectly fine for the beginning.
