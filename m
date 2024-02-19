From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: build with ffmpeg-full
Date: Mon, 19 Feb 2024 18:14:12 +0000
Message-ID: <289984.c1952978236@nixpkgs.nixlore.dev>
In-Reply-To: <289984@nixpkgs.nixlore.dev>
References: <289984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289984#issuecomment-1952978236
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a user of MPV myself, I really wouldn't want mpv to depend on ffmpeg-full by default.

As a maintainer of ffmpeg, I'm wary of closure size increases for niche features. I checked [Arch's ffmpeg](https://gitlab.archlinux.org/archlinux/packaging/packages/ffmpeg/-/blob/main/PKGBUILD?ref_type=heads) and it also doesn't include samba support. Given its niche, I don't think it's reasonable to have in the small variant.

I'd rather see this solution or adding smb support in default ffmpeg as last resorts if other (more appropriate) solutions aren't workable:

1. Would it be possible to achieve this using overrides instead?
2. It's a little hacky but the wrapper could also (ab)use LD_LIBRARY_PATH to inject a custom version of ffmpeg into MPV.
3. mpvFull sounds like an okay compromise but I'd rather have 1. or 2.
