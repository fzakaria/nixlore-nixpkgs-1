From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Mon, 09 Dec 2024 01:01:03 +0000
Message-ID: <360893.c2526569790@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2526569790
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am guessing here, but given that it works on omp and nvidia, I would assume that the problem is not with this adaptivecpp derivation, but maybe somewhere in how rocm is working on nixos. But that's just a guess.

In any case, unless we can find some "simple fix" by just supplying adaptivecpp with some parameter or including another buildInput or something like that, I would say that fixing this issue is out of scope of this PR, and I would say we can merge. Cpu and NVidia users gain the `generic` backend, and Amd users would have to use the `--acpp_targets=hip:gfx<version>` and supply a `--rocm-device-lib-path=...` , which should result in the same compilation as before.
I would be curious though, whether the `wrapProgram` can be entirely removed. @tdavidcl, could you try to remove the entire `postFixup` section and run again on the generic/nvidia backend? If that works, I guess the `wrapProgram` is not needed anymore.
