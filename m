From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python311Packages.openusd: 24.03 -> 24.05
Date: Mon, 22 Apr 2024 10:09:56 +0000
Message-ID: <305648.c2069004495@nixpkgs.nixlore.dev>
In-Reply-To: <305648@nixpkgs.nixlore.dev>
References: <305648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305648#issuecomment-2069004495
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't find an upstream issue yet, but this error is in the blender build logs:
```
blender> [ 94%] Building CXX object source/blender/io/usd/CMakeFiles/bf_io_usd.dir/hydra/material.cc.o
blender> /build/blender-4.1.1/source/blender/io/usd/hydra/instancer.cc: In member function 'virtual pxrInternal_v0_24__pxrReserved__::VtValue blender::io::hydra::InstancerData::get_data(const pxrInternal_v0_24__pxrReserved__::TfToken&) const':
blender> /build/blender-4.1.1/source/blender/io/usd/hydra/instancer.cc:55:38: error: 'struct pxrInternal_v0_24__pxrReserved__::HdInstancerTokens_StaticTokenType' has no member named 'instanceTransform'; did you mean 'instancerTransform'?
blender>    55 |   if (key == pxr::HdInstancerTokens->instanceTransform) {
blender>       |                                      ^~~~~~~~~~~~~~~~~
blender>       |                                      instancerTransform
blender> /build/blender-4.1.1/source/blender/io/usd/hydra/instancer.cc: In member function 'pxrInternal_v0_24__pxrReserved__::HdPrimvarDescriptorVector blender::io::hydra::InstancerData::primvar_descriptors(pxrInternal_v0_24__pxrReserved__::HdInterpolation) const':
blender> /build/blender-4.1.1/source/blender/io/usd/hydra/instancer.cc:78:33: error: 'struct pxrInternal_v0_24__pxrReserved__::HdInstancerTokens_StaticTokenType' has no member named 'instanceTransform'; did you mean 'instancerTransform'?
blender>    78 |         pxr::HdInstancerTokens->instanceTransform, interpolation, pxr::HdPrimvarRoleTokens->none);
blender>       |                                 ^~~~~~~~~~~~~~~~~
blender>       |                                 instancerTransform
```

It might be this point from the [OpenUSD changlog](https://github.com/PixarAnimationStudios/OpenUSD/blob/release/CHANGELOG.md):
> **Important**: Removed HD_USE_DEPRECATED_INSTANCER_PRIMVAR_NAMES. In 23.11, we introduced new names for the internal instancer primvars Hydra uses for instance transforms. The rename was important to avoid accidental collisions between custom authored primvars and the internal ones. At the same time, we introduced the HD_USE_DEPRECATED_INSTANCER_PRIMVAR_NAMES option to allow authors of Hydra render delegates time to update their implementations. We announced that the setting would be removed in 24.05. Render delegate authors who need more time to update their code should not adopt 24.05 until they have completed the transition.

So I guess we'll have to wait until they fix it upstream with one of the coming releases or until a patch is available. I assume more people care about having blender build and work than having the most recent OpenUSD version, so I figure we delay this until then?

Edit: Tracking issue for blender dependency updates: https://projects.blender.org/blender/blender/issues/118455
