From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: 4.0.5455 -> 4.0.6594
Date: Mon, 02 Dec 2024 16:49:36 +0000
Message-ID: <361077.c2512140404@nixpkgs.nixlore.dev>
In-Reply-To: <361077@nixpkgs.nixlore.dev>
References: <361077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361077#issuecomment-2512140404
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could reproduce that error:
```
       > Patching package microsoft.azure.functions.dotnetisolatednativehost/1.0.11
       > Patchelfing microsoft.azure.functions.dotnetisolatednativehost/1.0.11/contentFiles/any/any/workers/dotnet-isolated/bin/FunctionsNetHost as microsoft.azure.functions.dotnetisolatednativehost/1.0.11/co
ntentFiles/any/any/workers/dotnet-isolated/bin/FunctionsNetHost.47.nix-patched
       > Patchelfing microsoft.azure.functions.dotnetisolatednativehost/1.0.11/contentFiles/any/any/workers/dotnet-isolated/bin/FunctionsNetHost.dbg as microsoft.azure.functions.dotnetisolatednativehost/1.0.1
1/contentFiles/any/any/workers/dotnet-isolated/bin/FunctionsNetHost.dbg.47.nix-patched
       > patchelf: patchelf.cc:1095: void setSubstr(std::string&, unsigned int, const std::string&): Assertion `pos + t.size() <= s.size()' failed.
       > /nix/store/w9yd8z7rxbnafzkkpmh9mznkql1cp45d-patch-nupkgs/bin/patch-nupkgs: line 14:    60 Aborted                 (core dumped) /nix/store/xjlvb8x7z3f5rxxswa3c6ghay74a58jm-patchelf-0.15.0/bin/patchelf --add-needed libicui18n.so --add-needed libicuuc.so --add-needed libz.so --add-needed libssl.so "$tmp"
```
My first instict was adding those libraries to `buildInputs` but that doesn't seem to help:
```nix
  buildInputs = [
    openssl
    zlib
    icu
  ];
```
