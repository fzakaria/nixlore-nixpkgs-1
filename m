From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.9 -> 0.3.10
Date: Wed, 11 Sep 2024 12:21:02 +0000
Message-ID: <326867.c2343518064@nixpkgs.nixlore.dev>
In-Reply-To: <326867@nixpkgs.nixlore.dev>
References: <326867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326867#issuecomment-2343518064
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more testing last night it appears that ollama 3.9 and 3.10 don't work for me on cudaPackages 12.4 (the default). I'm not sure exactly where the problem lies, but ollama 3.5 works fine with both 12.3 and 12.4. 

```
Sep 07 15:59:47 sink1 ollama[1314]: time=2024-09-07T15:59:47.696-04:00 level=INFO source=server.go:625 msg="waiting for server to become available" status="llm server error"
Sep 07 15:59:47 sink1 ollama[1314]: /tmp/ollama1289771407/runners/cuda_v12/ollama_llama_server: error while loading shared libraries: libcudart.so.12: cannot open shared object file: No such file or directory
Sep 07 15:59:47 sink1 ollama[1314]: time=2024-09-07T15:59:47.947-04:00 level=ERROR source=sched.go:456 msg="error loading llama server" error="llama runner process has terminated: exit status 127"
```

I'm curious if anyone else has seen this with the cuda variant.
