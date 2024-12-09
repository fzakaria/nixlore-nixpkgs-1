From: "illuhad" <illuhad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Mon, 09 Dec 2024 04:38:08 +0000
Message-ID: <360893.c2526874036@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2526874036
X-GitHub-Login: illuhad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I noticed is that --rocm-device-lib-path and --rocm-device-libs-path (note the extra s) both appear in AdaptiveCpp source. However, the auto-generated json uses ..-lib-.., where as it reads in ..-libs-.., which seems like it might be a bug?

Yep, I think too that one of them is likely incorrect.

> Nonetheless, peppering in some debug statements, it doesn't seem like it actually ever receives those arguments from the json files, so maybe this is a dead-end path anyways? Even though acpp --help does show the correct arguments as default, e.g.:

`rocm-cxx-flags` only affects the ahead-of-time compilation flow (`--acpp-targets=hip`). The kind of flags that need to be taken into account there are entirely different for `generic`, so it neither needs them nor uses them. So I don't think this will play a role for JIT of `generic` target.

The fallback paths are not well tested. I think the main assumption is that we require a working ROCm installation, and a working ROCm installation will have a functioning `hipcc` that users can just invoke without having to configure paths first. 

Is it possible to fix `hipcc`? IIRC it might be possible to point AdaptiveCpp to a hipcc wrapper of your choice using `-DHIPCC_COMPILER`. This might be the easiest solution here.
