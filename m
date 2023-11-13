From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxGTK32: 3.2.3 -> 3.2.4
Date: Mon, 13 Nov 2023 00:09:45 +0000
Message-ID: <266945.c1807292941@nixpkgs.nixlore.dev>
In-Reply-To: <266945@nixpkgs.nixlore.dev>
References: <266945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266945#issuecomment-1807292941
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh how lovely, thanks @generic-pers0n ! it sounds like the timeframe works out such that we can just wait for that

here's my changes, in case they're useful just in moving up the timeline or anything like that. I don't think they're particularly idiomatic, I only ever intended them to be temporary
```
diff --git a/src/Tags.cpp b/src/Tags.cpp
index 50c940bcd..1833307fe 100644
--- a/src/Tags.cpp
+++ b/src/Tags.cpp
@@ -631,7 +631,7 @@ class ComboEditor final : public wxGridCellChoiceEditor
 public:
    ComboEditor(const wxArrayString& choices, bool allowOthers = false)
    :  wxGridCellChoiceEditor(choices, allowOthers)
-   ,  m_choices{ choices }
+   ,  m_choices(choices)
    ,  m_allowOthers{ allowOthers }
    {
    }
diff --git a/src/prefs/GUIPrefs.cpp b/src/prefs/GUIPrefs.cpp
index 1e6a93e56..36a73ee3b 100644
--- a/src/prefs/GUIPrefs.cpp
+++ b/src/prefs/GUIPrefs.cpp
@@ -80,7 +80,7 @@ void GUIPrefs::GetRangeChoices(
       wxT("145") ,
    };
    if (pCodes)
-      *pCodes = sCodes;
+      *pCodes = static_cast<const wxArrayStringEx&>(sCodes);
 
    static const std::initializer_list<TranslatableString> sChoices = {
       XO("-36 dB (shallow range for high-amplitude editing)") ,
-- 
```
(edit: syntax)
