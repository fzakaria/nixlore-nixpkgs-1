From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 23.1.7 -> 23.3.1, bump patches
Date: Thu, 14 Dec 2023 23:08:19 +0000
Message-ID: <274177.c1856904451@nixpkgs.nixlore.dev>
In-Reply-To: <274177@nixpkgs.nixlore.dev>
References: <274177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274177#issuecomment-1856904451
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR broke `pkgsi686Linux.mesa` build as:
```
$ nix build --no-link github:NixOS/nixpkgs/staging#pkgsi686Linux.mesa -L
...
../src/gallium/drivers/d3d12/d3d12_video_encoder_references_manager_av1.cpp: In member function 'void d3d12_video_encoder_references_manager_av1::print_virtual_dpb_entries()':
../src/gallium/drivers/d3d12/d3d12_video_encoder_references_manager_av1.cpp:212:17: error: format '%llu' expects argument of type 'long long unsigned int', but argument 3 has type 'std::vector<D3D12_VIDEO_ENCODER_AV1_REFERENCE_PICTURE_DESCRIPTOR>::size_type' {aka 'unsigned int'} [-Werror=format=]
  212 |    debug_printf("[D3D12 Video Encoder Picture Manager AV1] NumTexture2Ds is %d frames - "
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  213 |                 "Number of DPB virtual entries is %" PRIu64 " entries for frame with OrderHint "
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  214 |                 "%d (PictureIndex %d) are: \n%s \n",
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  215 |                 m_PhysicalAllocationsStorage.get_number_of_pics_in_dpb(),
  216 |                 m_CurrentFrameReferencesData.pVirtualDPBEntries.size(),
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                     |
      |                                                                     std::vector<D3D12_VIDEO_ENCODER_AV1_REFERENCE_PICTURE_DESCRIPTOR>::size_type {aka unsigned int}
cc1plus: some warnings being treated as errors
```
