From: "dkosovic" <dkosovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'IPsec Settings...' button greyed out in Plasma L2TP networkmanager GUI
Date: Sat, 24 Aug 2024 05:21:17 +0000
Message-ID: <336660.c2308122223@nixpkgs.nixlore.dev>
In-Reply-To: <336660@nixpkgs.nixlore.dev>
References: <336660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336660#issuecomment-2308122223
X-GitHub-Login: dkosovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue isn't with NetworkManager-l2tp's `utils.c` patch as that is only for the GTK3 and GTK4 based L2TP editor plugins (and the backend `nm-l2tp-service`).

Extract from plasma-nm's `l2tpipsecwidget.cpp` which has a `L2tpIpsecWidget::hasIpsecDaemon()` function:
- https://invent.kde.org/plasma/plasma-nm/-/blob/v6.1.4/vpn/l2tp/l2tpipsecwidget.cpp#L334
```C
QString ipsecBinary = QStandardPaths::findExecutable(QStringLiteral("ipsec"), QStringList()
     << QStringLiteral("/sbin") << QStringLiteral("/usr/sbin"));

// On some Linux distributions, ipsec executable has been renamed strongswan
if (ipsecBinary.isEmpty()) {
    ipsecBinary = QStandardPaths::findExecutable(QStringLiteral("strongswan"), QStringList()
         << QStringLiteral("/sbin") << QStringLiteral("/usr/sbin"));
}
```
Without a patch, plasma-nm only looks for `/sbin/ipsec`, `/usr/sbin/ipsec`, `/sbin/strongswan` or `/usr/sbin/strongswan` to determine if there is an IPsec daemon.
