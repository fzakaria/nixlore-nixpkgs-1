From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/nvidia: relax conditions eager loading nvidia-uvm
Date: Thu, 17 Apr 2025 23:20:07 +0000
Message-ID: <398355.rc2049749725@nixpkgs.nixlore.dev>
In-Reply-To: <398355.patch.419e4d1822f7@nixpkgs.nixlore.dev>
References: <398355@nixpkgs.nixlore.dev> <398355.patch.419e4d1822f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398355#discussion_r2049749725
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -343,14 +343,25 @@ in
> [...]
> +            # Exception is the open-source kernel module failing to load nvidia-uvm using softdep
> +            # for unknown reasons.
> +            # It affects CUDA: https://github.com/NixOS/nixpkgs/issues/334180
> +            # Previously nvidia-uvm was explicitly loaded only when xserver was enabled:
> +            # https://github.com/NixOS/nixpkgs/pull/334340/commits/4548c392862115359e50860bcf658cfa8715bde9
> +            # We are now loading the module eagerly for all users of the open driver (including headless).
> +            # If ordering issues are discovered (i.e. if nvidia-uvm gets loaded to early), it would
> +            # require more investigation on the underlying issue.

I'd just drop these, I think you said all there was to say earlier in the paragraph.

But to clarify my previous reviews, it's, imo, by-default (tautological) that "...it would require investigation of the underlying issue", and the extra bit of information I was suggesting to add is "we are not locking ourselves into more work because if we break somebody's usecase there's an obvious dumb hotfix". It's ok to skip it.
