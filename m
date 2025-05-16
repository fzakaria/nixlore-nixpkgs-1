From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd dependency cycles should be able to cause a build failure
Date: Fri, 16 May 2025 22:53:34 +0000
Message-ID: <360426.c2887808772@nixpkgs.nixlore.dev>
In-Reply-To: <360426@nixpkgs.nixlore.dev>
References: <360426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360426#issuecomment-2887808772
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about just running the command below.

I would like to avoid `grep -q` since errors will not show up in the build log when using it, making it really awkward to look at a Hydra log of a build failure and seeing no output. It's already frustrating that Nix-level errors (such as FOD hash mismatches) don't show up there, adding on to the "you have to go extra steps to find out what the actual error is" is bad, especially in this case where you'd have to modify the NixOS configuration to turn off the check to even build the *systemd-units*, on which you can *then* run *systemd-analyze* manually.

The whole */run* thing would also still be present meaning we'd have to use the bubblewrap duct-tape anyway AFAICT. (now that I think of it, that wasn't something I ran into using my first attempt? Did something in systemd change since then or did I mess up along the way?)

Catching *just* ordering cycles also seems a bit underwhelming given that we could also catch other things (such as the one shown above), but you do have a point when it comes to simplicity.
Adding any new checks would then require using `grep -e thing1 -e thing2` or such which could get tiring, especially since we'd miss out on upstream adding new checks/features so we'd have to constantly track additional lints, basically, if we wanted comprehensive coverage.
(also, if this is ever built and someone uses several *grep*s instead of using one call with all potential expressions I will watch you despair when fixing one error and only then seeing the others instead of getting a single list of all errors on the first run)
