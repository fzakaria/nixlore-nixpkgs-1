From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No hardware acceleration in photoprism
Date: Tue, 08 Oct 2024 16:31:03 +0000
Message-ID: <347056.c2400334208@nixpkgs.nixlore.dev>
In-Reply-To: <347056@nixpkgs.nixlore.dev>
References: <347056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347056#issuecomment-2400334208
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be a bit difficult to achieve this statically, because some cards offer multiple video adapters on their own and/or one can have multiple dedicated video adapters (iGPU + dedicated GPU) available. This would make `DeviceAllow` a bit difficult to use unless we let users specify it for their own setup.

 For VAAPI and friends, it may be better to instead grant access to `/dev/dri`.
 
 Note: there is a thread for a similar issue in the [Arch forums](https://bbs.archlinux.org/viewtopic.php?id=236714). They can get away with passing through `char-drm` however, at least on my NixOS systems this device node doesn't appear to be present.
