From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: 4.0.5455 -> 4.0.6594
Date: Wed, 04 Dec 2024 22:40:37 +0000
Message-ID: <361077.c2518704899@nixpkgs.nixlore.dev>
In-Reply-To: <361077@nixpkgs.nixlore.dev>
References: <361077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361077#issuecomment-2518704899
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Detegr or @gepbird could either of you check if the changes in #361450 make it build properly for you now?

@GGG-KILLER I cherry picked the commit from your PR on top of this and unfortunately the build failed.

Build log
```
       > Running phase: fixupPhase                                                                                                                                                                                
       > Patching package microsoft.azure.functions.dotnetisolatednativehost/1.0.11                                                                           
       > patchelf: cannot find section '.interp'. The input file is most likely statically linked                                                             
       > Patchelfing microsoft.azure.functions.dotnetisolatednativehost/1.0.11/contentFiles/any/any/workers/dotnet-isolated/bin/FunctionsNetHost as microsoft.azure.functions.dotnetisolatednativehost/1.0.11/contentFiles/any/any/workers/dotnet-isolated/bin/FunctionsNetHost.47.nix-patched
       > Patchelfing microsoft.azure.functions.dotnetisolatednativehost/1.0.11/contentFiles/any/any/workers/dotnet-isolated/bin/FunctionsNetHost.dbg as microsoft.azure.functions.dotnetisolatednativehost/1.0.11/contentFiles/any/any/workers/dotnet-isolated/bin/FunctionsNetHost.dbg.47.nix-patched
       > patchelf: patchelf.cc:1095: void setSubstr(std::string&, unsigned int, const std::string&): Assertion `pos + t.size() <= s.size()' failed.                                                                                                                                                                         
       > /nix/store/ng4s9mlk4phhnz4d59c14srfhrsv1cnz-patch-nupkgs/bin/patch-nupkgs: line 17:    72 Aborted                 (core dumped) /nix/store/xjlvb8x7z3f5rxxswa3c6ghay74a58jm-patchelf-0.15.0/bin/patchelf --add-needed libicui18n.so --add-needed libicuuc.so --add-needed libz.so --add-needed libssl.so "$tmp"
```
(going to sleep now)
