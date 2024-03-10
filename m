From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus : Added openvswitch integration to incus service
Date: Sun, 10 Mar 2024 19:19:15 +0000
Message-ID: <294754.c1987336645@nixpkgs.nixlore.dev>
In-Reply-To: <294754@nixpkgs.nixlore.dev>
References: <294754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294754#issuecomment-1987336645
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can see the existing tests here: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests/incus
> 
> Run tests with `nix-build -A nixosTests.incus.preseed` for example.
> 
> the test should exercise the integration between the two to make sure incus is working with ovs and vice versa.
> 
> we’ll want a separate test for this, so we can add it as a test for the openvswitch package too.
> 
> Feel free to drop in #lxc:nixos.org on matrix if you need any assistance, or ask here.

I have looked over the tests. My initial idea would be to take the preseed test ( https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/incus/preseed.nix ), but create the bridge using openvswitch. This should theoretically confirm that openvswitch integration is working, at least to the extent of creating a bridge which uses openvswitch. If openvswitch is not enabled, it should fail.

Additionally I suppose I could add some openvswitch commands to list the bridges which exist, to confirm they were created.

Is this kind of implementation what you're looking for?
