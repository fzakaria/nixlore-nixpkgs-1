From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_jitsi-meet_1.0.7531_=E2=86=92_2.0.9078?=
Date: Sat, 25 Nov 2023 10:33:03 +0000
Message-ID: <268753.c1826276368@nixpkgs.nixlore.dev>
In-Reply-To: <268753@nixpkgs.nixlore.dev>
References: <268753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268753#issuecomment-1826276368
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright, a bit of investigation later, it seems like https://download.jitsi.org/stable/ has a jitsi-meet version of 2.0.9111-1_all.deb but that package is quite small, since it's only a dummy package. investigating the debian metadata in the .deb yield following control file:
```
ackage: jitsi-meet
Version: 2.0.9111-1
Architecture: all
Maintainer: Jitsi Team <dev@jitsi.org>
Installed-Size: 13
Pre-Depends: jitsi-videobridge2 (= 2.3-61-g814bffd6-1)
Depends: jicofo (= 1.0-1057-1), jitsi-meet-web (= 1.0.7658-1), jitsi-meet-web-config (= 1.0.7658-1), jitsi-meet-prosody (= 1.0.7658-1)
Recommends: jitsi-meet-turnserver (= 1.0.7658-1)
Section: net
Priority: optional
Homepage: https://jitsi.org/meet
Description: WebRTC JavaScript video conferences
 Jitsi Meet is a WebRTC JavaScript application that uses Jitsi
 Videobridge to provide high quality, scalable video conferences.
 .
 It is a web interface to Jitsi Videobridge for audio and video
 forwarding and relaying.
```
so it basically install jitsi-meet-web and jitsi-meet-web-config in a version similiar to our jitsi-meet version. So I guess the jitsi-meet-web / jitsi-meet-web-config version of debian corresponds to our jitsi-meet version.
