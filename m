From: "illuhad" <illuhad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Sun, 08 Dec 2024 00:40:45 +0000
Message-ID: <360893.c2525361087@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2525361087
X-GitHub-Login: illuhad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi - this discussion has made it into the AdaptiveCpp discord ;)

Without having seen the JIT logs it's hard to say why `generic` fails - does it work with other JIT backends?

If ROCm thinks that it has generated the device binary successfully, then it is possible that there is an internal ROCm issue. IIRC there were also some ROCm versions where the retrieval of the ROCm log was prevented by a bug (in case of an error, ROCm would return before filling the error log). This might play a role here.
Otherwise it might also be worthwhile to look at the `ACPP_DEBUG_LEVEL=3` output - in particular, to check whether it finds and links the ROCm bitcode libraries.
Recent AdaptiveCpp versions (current `develop` branch) support the `ACPP_S2_DUMP_IR_FINAL=1` environment variable, which causes the final IR to be dumped to a file before handing it off to ROCm. This could be helpful for validation.
(See https://github.com/AdaptiveCpp/AdaptiveCpp/blob/develop/doc/env_variables.md#environment-variables-to-control-dumping-ir-during-jit-compilation)

I don't want get involved in your internal prioritization, but perhaps it is helpful for your decision process to outline how we see these compilation flows from the perspective of the AdaptiveCpp project.

* `generic` is where we've strongly focused all optimization and compiler functionality work for the last years.
* `generic` supports many features that `hip` and `cuda` do not (and cannot) support. The performance is also better.
* I see `hip`, `cuda` and `omp` as niche compilation flows that are primarily helpful for specific use cases (in particular certain types of interop), *not* for general purpose.
* `hip`/`cuda`/`omp` will be maintained, but it is very unlikely that they will see new features being added.
* `generic` and `hip`/`cuda`/`omp` are very, very different. From the compiler design, to the involved LLVM transformations and even the frontend. So `generic` running on e.g. `sm_86` is *not* comparable or related in any way to targeting `cuda:sm_86`. They are entirely independent compilers.
