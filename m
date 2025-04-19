From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: 4.8.5.0 -> 4.8.6.0
Date: Sat, 19 Apr 2025 14:51:39 +0000
Message-ID: <398334.c2816737708@nixpkgs.nixlore.dev>
In-Reply-To: <398334@nixpkgs.nixlore.dev>
References: <398334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398334#issuecomment-2816737708
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't compile locally 4.8.5.0 or 4.8.6.0. Means that something broke amnezia in the unstable channel.
Could someone help me? I am not actually a C++ programmer :(
As far as I understood, [the code](https://github.com/amnezia-vpn/amnezia-client/blob/4.8.6.0/client/daemon/interfaceconfig.h#L56-L57) is correct
@K900 @SuperSandro2000
```
In file included from /build/source/service/server/../../client/platforms/linux/daemon/dnsutilslinux.h:12,
                 from /build/source/service/server/../../client/platforms/linux/daemon/linuxdaemon.h:10,
                 from /build/source/service/server/localserver.h:21,
                 from /build/source/service/server/main.cpp:4:
/build/source/service/server/../../client/platforms/linux/daemon/dbustypeslinux.h: In function 'const QDBusArgument& operator>>(const QDBusArgument&, DnsResolver&)':
/build/source/service/server/../../client/platforms/linux/daemon/dbustypeslinux.h:49:26: warning: 'qsizetype QByteArray::count() const' is deprecated: Use size() or length() in>
   49 |     } else if (data.count() >= 4) {
      |                ~~~~~~~~~~^~
In file included from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstringview.h:10,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:728,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:14,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qdir.h:8,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/QDir:1,
                 from /build/source/service/server/main.cpp:1:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qbytearray.h:501:22: note: declared here
  501 |     inline qsizetype count() const noexcept { return size(); }
      |                      ^~~~~
In file included from /build/source/client/daemon/interfaceconfig.cpp:5:
/build/source/client/daemon/interfaceconfig.h:57:68: error: invalid use of incomplete type 'class QMap<QString, QString>'
   57 |       const QMap<QString, QString>& extra = QMap<QString, QString>()) const;
      |                                                                    ^
In file included from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qpair.h:7,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qarraydata.h:8,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qarraydataops.h:8,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qarraydatapointer.h:7,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qlist.h:8,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/QList:1,
                 from /build/source/client/daemon/interfaceconfig.h:8:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qcontainerfwd.h:23:43: note: declaration of 'class QMap<QString, QString>'
   23 | template <typename Key, typename T> class QMap;
```
