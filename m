From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox 120 crashing on WebGL on NixOS 23.05
Date: Fri, 24 Nov 2023 06:24:19 +0000
Message-ID: <269571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269571
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After the recent update of nixos-23.05 from f741f8a839912e272d7e87ccf4b9dbc6012cdaf9 to 8f1180704ac35baded1a74164365ac7cdfba6f38 (which included https://github.com/NixOS/nixpkgs/commit/197b65e46dafcb7167964bf4af6700ab7abc52a0, updating Firefox from 119.0.1 to 120.0) Firefox started crashing, apparently when WebGL gets used.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start `firefox` 120.0 with a clean profile.
2. Open https://webglsamples.org/aquarium/aquarium.html
3. Observe a crash.

### Additional context
Some crash reports:
- https://crash-stats.mozilla.org/report/index/bp-36fb9213-b16b-444e-8689-5b4620231124
- https://crash-stats.mozilla.org/report/index/bp-9e0300b5-8850-4638-9974-1dc1f0231124

These crash reports point to https://bugzilla.mozilla.org/show_bug.cgi?id=1861365, which shows a matching backtrace:
```
0	firefox	std::locale::operator=(std::locale const&)		context
1	firefox	std::ios_base::imbue(std::locale const&)		cfi
2	firefox	std::basic_ios<char, std::char_traits<char> >::imbue(std::locale const&)		cfi
3	libxul.so	sh::InitializeStream<std::__cxx11::basic_ostringstream<char, std::char_traits<char>, std::allocator<char> > >()	/build/firefox-120.0/gfx/angle/checkout/src/compiler/translator/Common.h:238	cfi
4	libxul.so	sh::TCompiler::setResourceString()	/build/firefox-120.0/gfx/angle/checkout/src/compiler/translator/Compiler.cpp:1294	inlined
4	libxul.so	sh::TCompiler::Init(ShBuiltInResources const&)	/build/firefox-120.0/gfx/angle/checkout/src/compiler/translator/Compiler.cpp:407	cfi
5	libxul.so	sh::ConstructCompiler(unsigned int, ShShaderSpec, ShShaderOutput, ShBuiltInResources const*)	/build/firefox-120.0/gfx/angle/checkout/src/compiler/translator/ShaderLang.cpp:368	cfi
6	libxul.so	mozilla::webgl::ShaderValidator::Create(unsigned int, ShShaderSpec, ShShaderOutput, ShBuiltInResources const&, ShCompileOptions)	/build/firefox-120.0/dom/canvas/WebGLShaderValidator.cpp:215	inlined
6	libxul.so	mozilla::WebGLContext::CreateShaderValidator(unsigned int) const	/build/firefox-120.0/dom/canvas/WebGLShaderValidator.cpp:196	inlined
6	libxul.so	mozilla::WebGLShader::CompileShader()	/build/firefox-120.0/dom/canvas/WebGLShader.cpp:98	cfi
```
The underlying problem might be somewhat different though, because the offending `-static-libstdc++` option is not present in any Hydra build logs (`-Bsymbolic-functions` is present though).

### Notify maintainers

@lovesegfault @mweinelt

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 23.05 (Stoat), 23.05.20231122.8f11807`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/etc/nix/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269571
