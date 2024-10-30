From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift
Date: Wed, 30 Oct 2024 03:45:41 +0000
Message-ID: <327836.c2445771687@nixpkgs.nixlore.dev>
In-Reply-To: <327836@nixpkgs.nixlore.dev>
References: <327836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327836#issuecomment-2445771687
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve asked in the infrastructure room. Though it seems hard to relate weird linker errors to builds hanging. It kind of looks more like Swift broke during a `staging` cycle, but the fact that it only happens on Hydra implies something must be really weird. We thought it might be the 256 file descriptor limit on Hydra that we’re in the process of fixing causing errors in the linker, but it doesn’t seem to be. If anyone wants to try and figure it out, I suggest starting at https://github.com/apple-oss-distributions/ld64/blob/47f477cb721755419018f7530038b272e9d0cdea/src/ld/InputFiles.cpp#L786 and looking for every `throw` that could be leading to that line of code.
