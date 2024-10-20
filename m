From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 20 Oct 2024 12:11:09 +0000
Message-ID: <308097.c2424891348@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2424891348
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> like ive pointed out in my comments earlier, the alvr appimage works with hardware encoding and i provided a package example for it, im not too familiar with working out dependencies and the like but i think it would be worth someone looking through it and comparing it to the from source to find out what we are missing.

I’ll try to look into it later to see if the source derivation is missing any dependencies compared to your binary tar one. Tho it might be just that the binary comes with some dependencies statically linked, which would make it hard for us to figure out what exactly is missing.

If we can’t figure it out, I believe we could get this PR merged as is, as it works really well, and then add documentation stating that nvidia users should use software encoding (also mentioning that software decoding seems to be broken on upstream and should be kept off). Making a PR for updating this as well as for fixing the hardware encoding issue should be easier and quicker once this is merged right? We could also make like a separate alvr-bin package with [your derivation](https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2365500655) for when hardware encoding is needed.
