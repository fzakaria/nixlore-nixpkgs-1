From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pypy3
Date: Thu, 04 Apr 2024 21:17:29 +0000
Message-ID: <301498.c2038240887@nixpkgs.nixlore.dev>
In-Reply-To: <301498@nixpkgs.nixlore.dev>
References: <301498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301498#issuecomment-2038240887
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, i started debugging this further and am currently testing a bodge fix. Seems that particular PR changed the way how nix handles python in a way where pypys assumption for loading libraries from argv[0] goes wrong. The bodge fix is to set `PYTHONPATH` env var during build phase. Not clean, but if that builds i'll probably PR it as a bodge until anyone else comes up with a better idea. Pypys install script is super weird....

Update: its weird, this vector might not be as promising as i'd have thought.
