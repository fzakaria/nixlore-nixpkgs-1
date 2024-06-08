From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: addressing a series of issues encountered while using Rust's self-contained `ld.lld`
Date: Sat, 08 Jun 2024 06:43:59 +0000
Message-ID: <314268.c2155840121@nixpkgs.nixlore.dev>
In-Reply-To: <314268@nixpkgs.nixlore.dev>
References: <314268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314268#issuecomment-2155840121
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > However this might be a different issue, i.e. maybe too many build cores on the system I am building from.
> > **UPDATE** Yes. When building with less cores, it becomes better.
> 
> I can't reproduce it on my 16-core, 32-thread system. Could you test the upstream repository? I'm curious whether the issue lies with `cargo test` or the test case itself.
> 
> You can test it with the following script:
> 
> ```shell
> git clone https://github.com/rust-lang/rustup.git --branch 1.26.0 --depth 1
> cd rustup
> rustup install 1.77.2
> cargo +1.77.2 test
> ```

I don't think we need to fix this in this PR. It's a AMD EPYC 7713P 64-Core, I often run into the problem that build systems and test suite are not exercised with this core count.
