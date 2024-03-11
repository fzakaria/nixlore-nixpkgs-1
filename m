From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lesspipe: cross-compilation regressed
Date: Mon, 11 Mar 2024 18:54:01 +0000
Message-ID: <295072.c1989207133@nixpkgs.nixlore.dev>
In-Reply-To: <295072@nixpkgs.nixlore.dev>
References: <295072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295072#issuecomment-1989207133
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tracking this in:
- https://github.com/abathur/resholve/issues/115

I've been trying to pick at a fix (in https://github.com/abathur/resholve/tree/fix_build_time_sed_cross), but I'm in a few weeks where I don't have much free time so I'll also context dump on the off chance someone's able to push on it. 

I think I may have patched around the various exec/format errors, but at the moment it's gummed up around a hang on the initialization of `subprocess.Popen` to invoke sed (i.e., at https://github.com/abathur/resholve/commit/719aa7321fb4429bdef3f49d0db0aff375ee4d36#diff-3791dcc7805ec6044570664bd7360fb4e9441c5987f7df8641b50e8bdac2df48R3697-R3705):
- CI build that hangs: https://github.com/abathur/resholve/actions/runs/8207553253/job/22449073657
- straced run of same: https://github.com/abathur/resholve/actions/runs/8207747438/job/22449713631

I haven't had much time to actually try to debug this beyond getting it reproduced in CI and confirming where it's hanging.
