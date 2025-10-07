From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Tue, 07 Oct 2025 17:21:28 +0000
Message-ID: <354755.c3377833980@nixpkgs.nixlore.dev>
In-Reply-To: <354755@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#issuecomment-3377833980
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clangd 21 has a new [BuiltinHeaders](https://clangd.llvm.org/config#builtinheaders) option that, when used alongside the unwrapped package, forms a better solution than my previous `-resource-dir` hack. So the workaround is to essentially:

- Use `llvmPackages_21.clang-unwrapped`
- Add the following to your `.clangd`:
```
CompileFlags:
  BuiltinHeaders: QueryDriver
```
