From: "pylasnier" <pylasnier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: project-slippi/Ishiiruka (not in nixpkgs)
Date: Wed, 07 Aug 2024 21:06:43 +0000
Message-ID: <332856.c2274348225@nixpkgs.nixlore.dev>
In-Reply-To: <332856@nixpkgs.nixlore.dev>
References: <332856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332856#issuecomment-2274348225
X-GitHub-Login: pylasnier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dug a little bit more and found where the problem is. The Rust update from 1.78 to 1.79 broke the CMake build, where the hyphens and underscores of the library file/module name have been swapped (this feels like an inevitable sort of bug with Cargo's crate naming schemes). As far as I can tell there is no change in nixpkgs other than the version bump that breaks this, so you're right that it is not nixpkgs. I'll have to open an issue elsewhere. I appreciate the guidance!
