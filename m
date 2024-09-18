From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cuda_nvprof: missing nvprof.lib in rpath of nvprof and children processes
Date: Wed, 18 Sep 2024 09:08:36 +0000
Message-ID: <342553.c2357915393@nixpkgs.nixlore.dev>
In-Reply-To: <342553@nixpkgs.nixlore.dev>
References: <342553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342553#issuecomment-2357915393
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if this is expected behaviour. If it is, feel free to close the issue but maybe documenting this would help. I'm sorry if I haven't done enough research before creating this issue.

No it's not expected. Could be another regression from splitting the outputs. We need to add `${!outputLib}/lib` to nvcprof's runpath I'd guess
