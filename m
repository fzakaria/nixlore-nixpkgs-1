From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fetch{rpm,deb}: init
Date: Thu, 28 Nov 2024 09:54:03 +0000
Message-ID: <359152.r2467333301@nixpkgs.nixlore.dev>
In-Reply-To: <359152@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152#pullrequestreview-2467333301
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in most cases, hooks should be preferred than using a fetcher which include unpacking, with the main usage for such fetchers being dynamically generated archives where the content does not change, but the file itself does.

Also, just adding an unpack hook to the nativeBuildInputs of fetchzip makes it work with that archive type.
