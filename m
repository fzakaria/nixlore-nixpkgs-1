From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: espanso (aarch64-darwin)
Date: Mon, 18 Dec 2023 17:46:57 +0000
Message-ID: <274769.c1861174267@nixpkgs.nixlore.dev>
In-Reply-To: <274769@nixpkgs.nixlore.dev>
References: <274769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274769#issuecomment-1861174267
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank Thank you so much for the quick fix! I keep running into these `libcxx.cxxabi` issues on darwin, I really want / need to learn more so I can contribute back!

Unfortunately I'm still getting a build error, which looks to be a sandbox issue:

```
  > Executing cargoInstallHook                                                                                    
       > ./scripts/create_bundle.sh: line 21: /bin/echo: Operation not permitted                                       
       > /nix/store/sf52i9wcklk5i5f2w15p0kng8dq3qqwx-stdenv-darwin/setup: line 140: pop_var_context: head of shell_variables not a function context
```

This seems to fix the issue: https://github.com/NixOS/nixpkgs/pull/275232

Could you take a look and if appropriate merge? Many thanks!
