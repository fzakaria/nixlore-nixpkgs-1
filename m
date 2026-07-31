From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.dolphin: File associations do not work on window managers other than Plasma 6
Date: Fri, 31 Jul 2026 21:48:44 +0000
Message-ID: <409986.c5147757172@nixpkgs.nixlore.dev>
In-Reply-To: <409986@nixpkgs.nixlore.dev>
References: <409986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409986#issuecomment-5147757172
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did anyone try to ask upstream to remove the `KSandbox::isInside()` check here (though looking at the impl it also lacks `{u"ask", true}` in the QVariantMap to ensure the dialog is always shown)? https://invent.kde.org/frameworks/kio/-/blob/master/src/widgets/kfileitemactions.cpp#L763

That would allow anyone to use portal dialogs just like Plasma itself does by injecting code via https://invent.kde.org/plasma/plasma-integration/-/blob/master/qt6/src/platformtheme/kioopenwith.cpp / https://invent.kde.org/plasma/plasma-integration/-/blob/master/qt6/src/platformtheme/kioopenwithxdp.cpp
