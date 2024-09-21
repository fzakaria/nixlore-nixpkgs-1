From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/obs-studio: optionally enable v4l2loopback
Date: Sat, 21 Sep 2024 21:32:20 +0000
Message-ID: <312112.c2365327705@nixpkgs.nixlore.dev>
In-Reply-To: <312112@nixpkgs.nixlore.dev>
References: <312112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312112#issuecomment-2365327705
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I worked more on this, here is what I did:
- Added the kernelModule option as suggested by @justinas 
- I have added @GaetanLepage work onto my commit, joining both of us as mantainers, so now this module enables obs studio with the option to wrap plugins, enable the v4l2loopback module if virtual camera support is desired
- Finished the vm test that @GaetanLepage started, I changed it a bit, so it does several tests to ensure that v4l2loopback is properly configured, and it launches obs with a flag to start the virtual camera. As for checking up that plugins are installed, I used a plugin for capturing vulkan games, and check if its added dependencies is found on path, looking at the logs you can also see that plugins are properly loaded, but couldn't find a way to capture specifics, I hope this is good enough.

Anything else that you guys think this module needs?
