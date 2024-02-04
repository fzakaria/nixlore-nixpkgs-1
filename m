From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpv: 0.36.0 -> 0.37.0
Date: Sun, 04 Feb 2024 17:54:57 +0000
Message-ID: <270691.c1925864501@nixpkgs.nixlore.dev>
In-Reply-To: <270691@nixpkgs.nixlore.dev>
References: <270691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270691#issuecomment-1925864501
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It’s failing because libplacebo is conditioned on Vulkan support in the derivation, but the build requires it regardless. It needs to be added unconditionally to mpv’s build inputs. (Whether to enable Vulkan by default on Darwin is a separate question. It appears to work, but I don’t know what upstream expects or requires from it on Darwin.)
> 
> Libplacebo supports vulkan on darwin through: [MoltenVK](https://github.com/KhronosGroup/MoltenVK) https://code.videolan.org/videolan/libplacebo#hardware-requirements

I wasn’t trying to suggest it didn’t or shouldn’t, and I apologize if I gave that impression. I wanted to address the failing build without getting sidetracked discussing what the default for `vulkanSupport` should be in the mpv derivation.

It seems like it probably should be the default, but I’d prefer to defer to the others here who have been giving good feedback and providing fixes for the issues. My only contribution really to this PR was the switch to `rcodesign`.
