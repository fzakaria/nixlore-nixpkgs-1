From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] telegram-desktop: 7.4.4 -> 7.5.3
Date: Fri, 11 Dec 2026 23:20:48 +0000
Message-ID: <595331.c7638506079@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331#issuecomment-7638506079
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ilya-fedin I did some more debugging with gemini 4 neon and your patch now works! The trick is

```diff
--- a/Telegram/cmake/telegram_widget_helper.cmake
+++ b/Telegram/cmake/telegram_widget_helper.cmake
@@ -124,6 +124,8 @@ if (WIN32)
 elseif (APPLE)
     include(cmake/widget_helper_hardening.cmake)

+    target_link_options(TelegramWidgetHelper PRIVATE "LINKER:-dead_strip_dylibs")
+
     set_target_properties(TelegramWidgetHelper PROPERTIES
         RUNTIME_OUTPUT_DIRECTORY ${output_folder}
         XCODE_ATTRIBUTE_CODE_SIGNING_ALLOWED NO
```
