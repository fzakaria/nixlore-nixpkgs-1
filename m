From: "illuhad" <illuhad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Fri, 13 Dec 2024 02:26:39 +0000
Message-ID: <360893.c2540397445@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2540397445
X-GitHub-Login: illuhad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blenderfreaky Are we looking at the same ROCm versions? IIRC there was a change where they changed how builtin bitcode libraries were included in the compilation. But it was back around ROCm 5.7.

I'm also a bit surprised to see `-nogpulib` in the nix compilation. This tells the compiler that bitcode libraries do *not* need to be included. But I'm not sure if this is related to our problem, or just a side effect of the change in bitcode handling that I mentioned.

EDIT: Notice the two different comgr actions:
* `AMD_COMGR_ACTION_COMPILE_SOURCE_WITH_DEVICE_LIBS_TO_BC`
* `AMD_COMGR_ACTION_COMPILE_SOURCE_TO_BC`

This indicates that the difference might be related to the mentioned ROCm change.
