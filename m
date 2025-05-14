From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: fix cross build
Date: Wed, 14 May 2025 19:34:40 +0000
Message-ID: <397033.c2881340394@nixpkgs.nixlore.dev>
In-Reply-To: <397033@nixpkgs.nixlore.dev>
References: <397033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397033#issuecomment-2881340394
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be a riscv specific issue:

```
mercurial> error: failed to run `rustc` to learn about target-specific information                                                                                                                            
mercurial>                                                                                                                                                                                                    
mercurial> Caused by:                                                                                                                                                                                         
mercurial>   process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --target riscv64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --cra
te-type staticlib --crate-type proc-macro --print=sysroot --print=split-debuginfo --print=crate-name --print=cfg -Wwarnings` (exit status: 1)                                                                 
mercurial>   --- stderr                                                                                                                                                                                       
mercurial>   error: Error loading target specification: Could not find specification for target "riscv64-unknown-linux-gnu". Run `rustc --print target-list` for a list of built-in targets                   
mercurial>     
```
