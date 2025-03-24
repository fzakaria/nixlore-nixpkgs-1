From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] endless-sky: 0.10.10 -> 0.10.12
Date: Mon, 24 Mar 2025 08:14:57 +0000
Message-ID: <388189.c2747252128@nixpkgs.nixlore.dev>
In-Reply-To: <388189@nixpkgs.nixlore.dev>
References: <388189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388189#issuecomment-2747252128
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new patch is well-formed but fails to apply. I think a minimal patch would be better, to avoid future conflicts.

```
diff --git a/source/Files.cpp b/source/Files.cpp
index f5dec21..ad57c55 100644
--- a/source/Files.cpp
+++ b/source/Files.cpp
@@ -115,6 +115,7 @@ void Files::Init(const char * const *argv)
 		else if(IsParent(STANDARD_PATH, resources))
 			resources = STANDARD_PATH / RESOURCE_PATH;
 #endif
+		resources = "%NIXPKGS_RESOURCES_PATH%";
 	}
 	// If the resources are not here, search in the directories containing this
 	// one. This allows, for example, a Mac app that does not actually have the
```
