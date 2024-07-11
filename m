From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 17.1.1 -> 17.1.2
Date: Thu, 11 Jul 2024 10:42:47 +0000
Message-ID: <326259.c2222603691@nixpkgs.nixlore.dev>
In-Reply-To: <326259@nixpkgs.nixlore.dev>
References: <326259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326259#issuecomment-2222603691
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The NixOS test is spamming the error
> 
> ```
> vm-test-run-gitlab> gitlab # [ 2070.861174] bundle[66491]: ERROR: The hook worker_start_hooks failed with exception (ArgumentError) "weakmap value was not a string".
> vm-test-run-gitlab> gitlab # [ 2070.861966] bundle[66491]: {"timestamp":"2024-07-11T09:30:42.847Z","pid":66491,"message":"Early termination of worker"}
> ```

The error message seems to come from [gitlab's prometheus lib](https://gitlab.com/gitlab-org/ruby/gems/prometheus-client-mmap/-/blob/master/ext/fast_mmaped_file_rs/src/mmap.rs#L396)
