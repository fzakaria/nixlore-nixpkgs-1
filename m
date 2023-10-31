From: "jim3692" <jim3692@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-{beta,devedition}-unwrapped: 119.0b9 -> 120.0b4
Date: Tue, 31 Oct 2023 12:03:28 +0000
Message-ID: <264553.c1787086419@nixpkgs.nixlore.dev>
In-Reply-To: <264553@nixpkgs.nixlore.dev>
References: <264553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264553#issuecomment-1787086419
X-GitHub-Login: jim3692
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may need some help.

Firefox Dev Edition:
```
In file included from /build/firefox-120.0/toolkit/components/remote/nsDBusRemoteClient.cpp:9:
In file included from /build/firefox-120.0/toolkit/components/remote/nsDBusRemoteClient.h:15:
In file included from /build/firefox-120.0/mozobj/dist/include/mozilla/DBusHelpers.h:10:
/build/firefox-120.0/mozobj/dist/system_wrappers/dbus/dbus.h:3:15: fatal error: 'dbus/dbus.h' file not found
#include_next <dbus/dbus.h>
              ^~~~~~~~~~~~~
1 error generated.
make[3]: *** [/build/firefox-120.0/config/rules.mk:690: nsDBusRemoteClient.o] Error 1
make[3]: Leaving directory '/build/firefox-120.0/mozobj/toolkit/components/remote'
make[2]: *** [/build/firefox-120.0/config/recurse.mk:72: toolkit/components/remote/target-objects] Error 2
make[2]: *** Waiting for unfinished jobs....
```
Firefox Beta:
```
In file included from /build/firefox-120.0/toolkit/components/remote/nsDBusRemoteServer.cpp:8:
In file included from /build/firefox-120.0/toolkit/components/remote/nsDBusRemoteServer.h:13:
In file included from /build/firefox-120.0/mozobj/dist/include/mozilla/DBusHelpers.h:10:
/build/firefox-120.0/mozobj/dist/system_wrappers/dbus/dbus.h:3:15: fatal error: 'dbus/dbus.h' file not found
#include_next <dbus/dbus.h>
              ^~~~~~~~~~~~~
/build/firefox-120.0/toolkit/components/protobuf/src/google/protobuf/generated_message_tctable_lite.cc:1631:10: warning: 'return' will never be executed [-Wunreachable-code-return]
  return Error(PROTOBUF_TC_PARAM_PASS);
         ^~~~~
1 error generated.
make[3]: *** [/build/firefox-120.0/config/rules.mk:690: nsDBusRemoteServer.o] Error 1
make[3]: Leaving directory '/build/firefox-120.0/mozobj/toolkit/components/remote'
make[2]: *** [/build/firefox-120.0/config/recurse.mk:72: toolkit/components/remote/target-objects] Error 2
make[2]: *** Waiting for unfinished jobs....
```
