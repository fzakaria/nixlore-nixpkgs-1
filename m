From: "jodogne" <jodogne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orthanc: init at 1.12.6, nixos/orthanc: init
Date: Thu, 13 Mar 2025 10:44:15 +0000
Message-ID: <385329.c2720795728@nixpkgs.nixlore.dev>
In-Reply-To: <385329@nixpkgs.nixlore.dev>
References: <385329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385329#issuecomment-2720795728
X-GitHub-Login: jodogne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol: Thanks for your work on packaging Orthanc for NixOS! Regarding the [following family of errors](https://gist.github.com/drupol/6ac3541b9845c5ea4609073be2ab044b):

```
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: (.text+0x1114): undefined reference to `dcmtk::log4cplus::detail::get_macro_body_oss[abi:cxx11]()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: (.text+0x1219): undefined reference to `dcmtk::log4cplus::detail::macro_forced_log(dcmtk::log4cplus::Logger const&, int, OFString const&, char const*, int, char const*)'
[...]
```

This is presumably an issue within the DCMTK package for NixOS. You could try adding the argument `-DDCMTK_LIBRARIES:STRING=oflog` while invoking the `cmake` command. You could have an interest in the [old build instructions for Orthanc](https://orthanc.uclouvain.be/hg/orthanc/file/tip/OrthancServer/Resources/OldBuildInstructions.txt).
