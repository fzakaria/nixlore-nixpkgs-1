From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: update to git master to fix build with Qt 6.8
Date: Tue, 08 Oct 2024 20:50:48 +0000
Message-ID: <347291.rc1792493615@nixpkgs.nixlore.dev>
In-Reply-To: <347291@nixpkgs.nixlore.dev>
References: <347291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347291#discussion_r1792493615
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/qt68.patch b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/qt68.patch
> @@ -0,0 +1,355 @@
> [...]
> +index 8c98b96d1..d7692e0be 100644
> +--- a/Telegram/SourceFiles/lang/lang_cloud_manager.cpp
> ++++ b/Telegram/SourceFiles/lang/lang_cloud_manager.cpp
> +@@ -434,7 +434,6 @@ void CloudManager::requestLanguageAndSwitch(
> + 
> + void CloudManager::sendSwitchingToLanguageRequest() {
> + 	if (!_api) {
> +-		_switchingToLanguageId = -1;

The `QChar` constructs are self-explanatory, but what's with this line?
