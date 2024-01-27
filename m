From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: darwin.moltenvk 1.2.4
Date: Sat, 27 Jan 2024 15:50:52 +0000
Message-ID: <284281.c1913197563@nixpkgs.nixlore.dev>
In-Reply-To: <284281@nixpkgs.nixlore.dev>
References: <284281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284281#issuecomment-1913197563
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. This was brought to my attention in the staging channel on Matrix. I plan to get a fix out this weekend. 

Most likely, unstable will be bumped to the version that matches the Vulkan SDK in unstable and 23.11 will be bumped to an older version corresponding to the SDK in 23.11.

Updates have been blocked because the patches to the Xcode project files stopped applying with 1.2.5. The upstream project files aren’t compatible with the open-source xcodebuild implementation we have to use. I want to replace them with something easier to maintain (probably using Meson), but I haven’t had the bandwidth.

https://github.com/KhronosGroup/MoltenVK/pull/1947 adds support for building MoltenVK with CMake, but it appears to have stalled. If it ever gets merged, we can consider switching to it.
