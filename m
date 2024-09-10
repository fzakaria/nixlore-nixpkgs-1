From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: skanpage: failing to start on sway
Date: Tue, 10 Sep 2024 19:02:38 +0000
Message-ID: <305959.c2341795938@nixpkgs.nixlore.dev>
In-Reply-To: <305959@nixpkgs.nixlore.dev>
References: <305959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305959#issuecomment-2341795938
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like all the issue here is misusing Qt environment variables.
1. If you force `QT_QPA_PLATFORM=wayland`, install the plugin globally. Otherwise don't set it (let Qt choose the best backend automatically) or do `QT_QPA_PLATFORM=wayland;xcb` at least so Qt can fallback to xcb.
2. By setting QT_STYLE_OVERRIDE, you force Qt to use the style for both QtWidgets and QtQuick. This is not going to work as currently no QtWidgets theme provide a QtQuick one, so you have to always set different names for that. The only way out is using qt6ct as Qt uses QT_STYLE_OVERRIDE with the top priority: https://github.com/qt/qtdeclarative/blob/9ea281b3b5a8a6eeef9db597761de84fe8ccbaf2/src/quickcontrols/qquickstyle.cpp#L129.
