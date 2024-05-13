From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.kdeconnect-kde: hardcode sshfs path
Date: Mon, 13 May 2024 14:37:22 +0000
Message-ID: <311269.rc1598593140@nixpkgs.nixlore.dev>
In-Reply-To: <311269.rc1598459598@nixpkgs.nixlore.dev>
References: <311269@nixpkgs.nixlore.dev> <311269.rc1598459598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311269#discussion_r1598593140
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdeconnect-kde/remove-old-host-key-algorithms.patch b/pkgs/kde/gear/kdeconnect-kde/remove-old-host-key-algorithms.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 29e94f3b..802ba679 100644
> +--- a/plugins/sftp/mounter.cpp
> ++++ b/plugins/sftp/mounter.cpp
> +@@ -122,7 +122,6 @@ void Mounter::onPacketReceived(const NetworkPacket &np)
> +                       << QStringLiteral("-o") << QStringLiteral("IdentityFile=") + KdeConnectConfig::instance().privateKeyPath()
> +                       << QStringLiteral("-o") << QStringLiteral("StrictHostKeyChecking=no") // Do not ask for confirmation because it is not a known host
> +                       << QStringLiteral("-o") << QStringLiteral("UserKnownHostsFile=/dev/null") // Prevent storing as a known host
> +-                      << QStringLiteral("-o") << QStringLiteral("HostKeyAlgorithms=+ssh-dss\\,ssh-rsa") // https://bugs.kde.org/show_bug.cgi?id=351725

Updated the patch and the comment.
