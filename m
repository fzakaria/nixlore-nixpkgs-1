From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium/Electron applications can no longer find libGL/etc.
Date: Wed, 22 Nov 2023 15:48:12 +0000
Message-ID: <269104.c1823022362@nixpkgs.nixlore.dev>
In-Reply-To: <269104@nixpkgs.nixlore.dev>
References: <269104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269104#issuecomment-1823022362
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is confusing, because the most privy thing seems to be libGL being removed from Cairo's propagatedBuildInputs. However, libGL is already in Chromium's regular buildInputs, presumably because it needs the headers anyways. So I am not quite sure what really changed that would cause this. Maybe a better approach would be to actually inspect the results to see what is coming out of it...

@alyssais Sorry to bother, but since you updated the Cairo derivation, do you happen to know what may be going on here? I'm guessing this bug is a latent issue that the Cairo update did not actually cause, but I can't figure it out so far.
