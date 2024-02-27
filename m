From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Tue, 27 Feb 2024 14:59:59 +0000
Message-ID: <282377.c1966744484@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1966744484
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for causing some breakage there. I've also thought a bit about how this could be prevented, but the only thing that came to mind would have been some overlayfs (or other union fs) type addition to `environment.etc`. I suppose we should maybe add an assert to the pipewire module that checks for `environment.etc` entries for PipeWire and warns about them, suggesting what to do instead now (kinda forgot about creating one in the process of this PR). I'll open up another PR for that later today

_Edit: Thanks for bringing this to my attention btw_
