From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Wed, 19 Jun 2024 23:20:10 +0000
Message-ID: <268378.rc1646750396@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1617940236@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1617940236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1646750396
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/fetch-model.nix b/pkgs/by-name/co/comfyui/fetch-model.nix

Apologies if I'm being overly verbose/pedantic:  It sounds like you're saying we shouldn't be trying to store a derivation by any kind of filename since changing the filename (an immaterial aspect of the file from Nix's perspective) causes a re-download and duplicate storage of the file - thus we should not do that.  Is that correct?

I'm fine with that if it's the case, and the filename symlinked in the end is the only thing we care about.

I am happy to remove this utility entirely, and simply suggest in documentation how one might use a bearer token.  I'd come across the `netrc` stuff before (in that very post I think) - it may be my ignorance but it seemed like a less ideal way to go about handling a sensitive token, especially when there may be multiple of them needed.  I'm using `agenix-rekey` to manage my secrets currently but I understand not everyone can/should do that.
