From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overskride: init at 0.5.6
Date: Fri, 22 Dec 2023 23:30:55 +0000
Message-ID: <269055.c1868129061@nixpkgs.nixlore.dev>
In-Reply-To: <269055@nixpkgs.nixlore.dev>
References: <269055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269055#issuecomment-1868129061
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The AppStream file is invalid upstream. I remember I had to modify it myself to make it pass the test.

EDIT: found it. Here's a patch in case you want to re-enable the test.
```diff
diff -ruN a/data/io.github.kaii_lb.Overskride.appdata.xml.in b/data/io.github.kaii_lb.Overskride.appdata.xml.in
--- a/data/io.github.kaii_lb.Overskride.appdata.xml.in	2023-10-20 17:00:59.929452098 +0300
+++ b/data/io.github.kaii_lb.Overskride.appdata.xml.in	2023-12-23 01:32:38.394069733 +0200
@@ -3,7 +3,20 @@
 	<id>io.github.kaii_lb.Overskride.desktop</id>
 	<metadata_license>CC0-1.0</metadata_license>
 	<project_license>GPL-3.0-or-later</project_license>
+	<name>Overskride</name>
+	<url type="homepage">https://github.com/kaii-lb/overskride</url>
+	<summary>A simple yet powerful bluetooth client.</summary>
 	<description>
 	  <p>No description</p>
 	</description>
+	<content_rating type="oars-1.1" />
+	<screenshots>
+	  <screenshot>
+	    <image type=source>https://github.com/kaii-lb/overskride/raw/main/assets/images/overskride.png</image>
+	    <caption>Overskride</caption>
+	  </screenshot>
+	</screenshots>
+	<releases>
+		<release version="0.4.3" date="2023-10-01" />
+	</releases>
 </component>
```
