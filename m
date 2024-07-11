From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: flycast
Date: Thu, 11 Jul 2024 11:50:22 +0000
Message-ID: <326260.c2222724947@nixpkgs.nixlore.dev>
In-Reply-To: <326260@nixpkgs.nixlore.dev>
References: <326260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326260#issuecomment-2222724947
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actual error:

```
/build/source/core/network/miniupnp.cpp:46:33: error: too few arguments to function 'int UPNP_GetValidIGD(UPNPDev*, UPNPUrls*, IGDdatas*, char*, int, char*, int)'
   46 |         error = UPNP_GetValidIGD(devlist, &urls, &data, lanAddress, sizeof(lanAddress));
      |                 ~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/core/network/miniupnp.cpp:21:
/nix/store/vmzxminj8mwfw81whay2524c4b6w321q-miniupnpc-2.2.8/include/miniupnpc/miniupnpc.h:122:1: note: declared here
  122 | UPNP_GetValidIGD(struct UPNPDev * devlist,
      | ^~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/flycast.dir/build.make:2582: CMakeFiles/flycast.dir/core/network/miniupnp.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
```

can you retest with #326057 applied? (e.g. as an overlay)
