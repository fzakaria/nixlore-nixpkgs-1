From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-ffmpeg: fix libaribcaption inconsistency
Date: Sat, 13 Jan 2024 15:02:52 +0000
Message-ID: <280657.c1890481181@nixpkgs.nixlore.dev>
In-Reply-To: <280657@nixpkgs.nixlore.dev>
References: <280657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280657#issuecomment-1890481181
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anund there are also patches in ffmpeg's code starting at line 352 that make the same check. They need to be fixed in order to build properly on darwin. I think just copying them and using old.extraPatches should solve it, maybe you can just remove the second one (as upstream will only upgrade to ffmpeg-7).
