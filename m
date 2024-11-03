From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: switch to apple-sdk_11
Date: Sun, 03 Nov 2024 22:51:53 +0000
Message-ID: <352923.c2453606994@nixpkgs.nixlore.dev>
In-Reply-To: <352923@nixpkgs.nixlore.dev>
References: <352923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352923#issuecomment-2453606994
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, the apple sdk frameworks used to need to be declared individually but are all now provided by `apple-sdk`. The `stdenv` automatically gets `apple-sdk` for the SDK we build with and a deployment target SDK, referred to as `minSDKVersion`. This just changes to use the new format of declaring apple-sdk overrides when you need to change it. Having said that, I'm not so sure we really need the 11 build version explicitly declared here, but I didn't want to change your package to behave any differently than it did before since I don't use/maintain it.
